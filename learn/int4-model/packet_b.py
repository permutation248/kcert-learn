"""Emit the independently proved byte packet in the dequantization reference MLIR."""

import argparse
import difflib
from pathlib import Path


def emit_packet_source(source):
    marker = '      %w_shift0 = arith.shrui'
    if source.count(marker) != 1:
        raise ValueError('Expected one sequential dequantization body')
    operations = [
        '      %packet_255 = arith.constant 255 : i32',
        '      %packet_240 = arith.constant 240 : i32',
        '      %packet_12 = arith.constant 12 : i32',
    ]
    for pair in range(4):
        for short, operand in (('w', '%packed_weight'), ('z', '%packed_zero')):
            tag = f'{short}{pair}'
            operations.extend([
                f'      %packet_shift_{tag} = arith.shrui {operand}, %shift{2*pair} : i32',
                f'      %packet_byte_{tag} = arith.andi %packet_shift_{tag}, %packet_255 : i32',
                f'      %packet_lo_{tag} = arith.andi %packet_byte_{tag}, %mask : i32',
                f'      %packet_hi_{tag} = arith.andi %packet_byte_{tag}, %packet_240 : i32',
                f'      %packet_hi_at16_{tag} = arith.shli %packet_hi_{tag}, %packet_12 : i32',
                f'      %packet_{tag} = arith.ori %packet_lo_{tag}, %packet_hi_at16_{tag} : i32',
            ])
    insertion = source.index(marker)
    packed = source[:insertion] + '\n'.join(operations) + '\n' + source[insertion:]
    for lane in range(8):
        pair, high = divmod(lane, 2)
        for short, operand in (('w', '%packed_weight'), ('z', '%packed_zero')):
            anchor = f'%{short}_shift{lane} = arith.shrui {operand}, %shift{lane} : i32'
            if packed.count(anchor) != 1:
                raise ValueError(f'Expected one lane extraction at {anchor}')
            packed = packed.replace(anchor,
                f'%{short}_shift{lane} = arith.shrui %packet_{short}{pair}, %shift{4*high} : i32')
    return packed


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--input', type=Path, required=True)
    parser.add_argument('--out', type=Path, required=True)
    args = parser.parse_args()
    args.out.mkdir(parents=True)
    source = (args.input/'source.mlir').read_text()
    packet = emit_packet_source(source)
    (args.out/'source.mlir').write_text(packet)
    (args.out/'contract.json').write_bytes((args.input/'contract.json').read_bytes())
    (args.out/'source.diff').write_text(''.join(difflib.unified_diff(source.splitlines(keepends=True),
        packet.splitlines(keepends=True), 'sequential/source.mlir', 'packet/source.mlir')))


if __name__ == '__main__':
    main()
