"""Use the same proved adjacent INT4 byte packet within GEMV's scalar decode."""

import argparse
import difflib
from pathlib import Path


def emit_packet_source(source):
    old = '''        %shift_index = arith.addi %high_shift, %low_shift : index
        %shift = arith.index_castui %shift_index : index to i32'''
    new = '''        %shift_index = arith.muli %high_shift, %four : index
        %shift = arith.index_castui %shift_index : index to i32'''
    if source.count(old) != 1:
        raise ValueError('Expected one column-to-lane mapping')
    text = source.replace(old, new)
    decode = '''          %shifted_weight = arith.shrui %packed_weight, %shift : i32
          %shifted_zero = arith.shrui %packed_zero, %shift : i32'''
    operations = ['%packet_shift = arith.index_castui %low_shift : index to i32',
                  '%packet_255 = arith.constant 255 : i32', '%packet_240 = arith.constant 240 : i32',
                  '%packet_12 = arith.constant 12 : i32']
    for kind in ('weight', 'zero'):
        operations.extend([
            f'%raw_byte_{kind} = arith.shrui %packed_{kind}, %packet_shift : i32',
            f'%byte_{kind} = arith.andi %raw_byte_{kind}, %packet_255 : i32',
            f'%lo_{kind} = arith.andi %byte_{kind}, %mask : i32',
            f'%hi_{kind} = arith.andi %byte_{kind}, %packet_240 : i32',
            f'%high_at16_{kind} = arith.shli %hi_{kind}, %packet_12 : i32',
            f'%packet_{kind} = arith.ori %lo_{kind}, %high_at16_{kind} : i32',
            f'%shifted_{kind} = arith.shrui %packet_{kind}, %shift : i32',
        ])
    if text.count(decode) != 1:
        raise ValueError('Expected one scalar decode')
    return text.replace(decode, '\n'.join('          '+op for op in operations))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--input', type=Path, required=True)
    parser.add_argument('--out', type=Path, required=True)
    args = parser.parse_args()
    target = args.out/'gemv'
    target.mkdir(parents=True)
    source = (args.input/'source.mlir').read_text()
    packet = emit_packet_source(source)
    (target/'source.mlir').write_text(packet)
    (target/'contract.json').write_bytes((args.input/'contract.json').read_bytes())
    (target/'source.diff').write_text(''.join(difflib.unified_diff(source.splitlines(keepends=True),
        packet.splitlines(keepends=True), 'sequential/source.mlir', 'packet/source.mlir')))


if __name__ == '__main__':
    main()
