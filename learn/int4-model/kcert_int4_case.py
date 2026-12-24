"""Generate and validate the sequential-nibble AWQ experiment using Python stdlib."""
from __future__ import annotations

import argparse
from hashlib import sha256
import json
from pathlib import Path
import struct


GEMV = Path("bench/quant/awq_gemv/kcert/a100/full_4096x4096")
DEQUANT = Path("bench/quant/awq_dequantize/kcert/a100/f16")
LEGACY_SHIFTS = (0, 16, 4, 20, 8, 24, 12, 28)
SEQUENTIAL_SHIFTS = tuple(range(0, 32, 4))
GEMV_ROWS = (0, 1, 31, 32, 33, 127, 128, 129, 4095, 4096)
DEQUANT_ROWS = (0, 1, 127, 128, 129, 255, 256)
SENTINEL = b"\xa5\xa5"


def replace_once(source, old, new):
    if source.count(old) != 1:
        raise ValueError(f"expected one source anchor: {old!r}")
    return source.replace(old, new, 1)


def sequential_gemv(source):
    """Change only the bit layout and preserve the operation positions of the schedule."""
    source = replace_once(source, "%sixteen = arith.constant 16 : index", "%pair_stride = arith.constant 8 : index")
    source = replace_once(source, "%high_shift = arith.muli %parity, %sixteen", "%high_shift = arith.muli %parity, %four")
    return replace_once(source, "%low_shift = arith.muli %half_lane, %four", "%low_shift = arith.muli %half_lane, %pair_stride")


def paired_dequant(source, shifts):
    """Place the two scalar sitofp operations consecutively, prior to scaling and stores."""
    starts = [f"      %w_shift{lane} = arith.shrui" for lane in range(8)]
    tail = '    } {kcert.id = "elem"}'
    anchors = [*starts, tail]
    if any(source.count(anchor) != 1 for anchor in anchors):
        raise ValueError("dequantization body differs from the expected scalar template")
    positions = [source.index(anchor) for anchor in anchors]
    if positions != sorted(positions):
        raise ValueError("unexpected lane order")
    decode, cast, stores = [], [], []
    for lane, (start, end) in enumerate(zip(positions, positions[1:])):
        finish = f"      %converted{lane} = arith.sitofp %difference{lane} : i32 to f16\n"
        block = source[start:end]
        if block.count(finish) != 1:
            raise ValueError(f"missing scalar conversion for lane {lane}")
        prepare, writeback = block.split(finish)
        decode.append(prepare)
        cast.append(finish)
        stores.append(writeback)
    pairs = "".join(
        decode[lane] + decode[lane+1] + cast[lane] + cast[lane+1] + stores[lane] + stores[lane+1]
        for lane in range(0, 8, 2)
    )
    text = source[:positions[0]] + pairs + source[positions[-1]:]
    for lane, (old, new) in enumerate(zip(LEGACY_SHIFTS, shifts)):
        text = replace_once(text, f"%shift{lane} = arith.constant {old} : i32", f"%shift{lane} = arith.constant {new} : i32")
    return text


def nibble(word, shift):
    return (word >> shift) & 15


def pack(values, *, legacy=False):
    shifts = LEGACY_SHIFTS if legacy else SEQUENTIAL_SHIFTS
    if len(values) != len(shifts) or any(not 0 <= value <= 15 for value in values):
        raise ValueError("expected eight unsigned nibbles")
    return sum(value << shift for value, shift in zip(values, shifts))


def repack_pair(word, pair):
    byte = (word >> (8 * pair)) & 0xff
    return (byte & 15) | ((byte & 0xf0) << 12)


def _pack_words(words):
    return b"".join(struct.pack("<I", word) for word in words)


def _weights(row, pack_column):
    return tuple((3*row + 5*lane + 7*pack_column) % 16 for lane in range(8))


def _zeros(group, pack_column):
    return tuple((15*group + 3*lane + 5*pack_column) % 16 for lane in range(8))


def _scales(group, pack_column):
    return tuple(1 + (group + lane + pack_column) % 4 for lane in range(8))


def _activation(row):
    return (11*row + 7) % 17 - 8


def _logical_rows(rows, group_size, packs):
    for row in range(rows):
        group = row // group_size
        yield tuple(
            (weight-zero)*scale
            for pack_column in range(packs)
            for weight, zero, scale in zip(_weights(row, pack_column), _zeros(group, pack_column), _scales(group, pack_column))
        )


def dequant_payloads(*, legacy=False):
    weights = _pack_words(pack(_weights(row, 0), legacy=legacy) for row in range(256))
    zeros = _pack_words(pack(_zeros(group, 0), legacy=legacy) for group in range(2))
    scales = b"".join(struct.pack("<8e", *(n/64 for n in _scales(group, 0))) for group in range(2))
    return weights, zeros, scales


def dequant_expected(rows):
    if not 0 <= rows <= 256:
        raise ValueError("dequant rows outside [0, 256]")
    active = b"".join(struct.pack("<8e", *(n/64 for n in row)) for row in _logical_rows(rows, 128, 1))
    return active + SENTINEL*(8*(256-rows))


def dequant_caller(rows, *, legacy=False):
    if not 0 <= rows <= 256:
        raise ValueError("dequant rows outside [0, 256]")
    sizes = (4*256, 4*2, 2*16, 2*2048)
    payloads = (*dequant_payloads(legacy=legacy), SENTINEL*2048)
    allocations = []
    for index, (size, payload) in enumerate(zip(sizes, payloads)):
        if len(payload) != size:
            raise AssertionError("incorrect fixture size")
        base = 1048576*(index+1)
        guard = bytes([0xd0+index])*16
        allocations.append(dict(identity=index, base=base, virtual_base=base, size=size+16, live=True,
                                readable=True, writable=index == 3, bytes=list(payload+guard)))
    return {"arguments": [{"allocation": i} for i in range(4)] + [{"integer": rows}],
            "allocations": allocations}


def gemv_payloads(*, legacy=False):
    # Four different four-byte words cycle across the 512 packed columns.
    weights = b"".join(_pack_words(pack(_weights(row, p), legacy=legacy) for p in range(4))*128
                       for row in range(4096))
    zeros = b"".join(_pack_words(pack(_zeros(group, p), legacy=legacy) for p in range(4))*128
                     for group in range(32))
    scales = b"".join(struct.pack("<32e", *(s/64 for p in range(4) for s in _scales(group, p)))*128
                      for group in range(32))
    activations = struct.pack("<4096e", *(_activation(row)/8 for row in range(4096)))
    return weights, zeros, scales, activations


def gemv_expected(rows, *, vectors=1):
    if not 0 <= rows <= 4096 or vectors not in (0, 1):
        raise ValueError("GEMV scalars outside the source contract")
    if vectors == 0:
        return SENTINEL*4096
    # Every term is a multiple of 2^-9 and the largest possible absolute
    # sum of its integer numerators is below 2^24. FP32 addition is exact.
    accumulator = [0]*32
    for i, row in enumerate(_logical_rows(rows, 128, 4)):
        activation = _activation(i)
        accumulator = [total + n*activation for total, n in zip(accumulator, row)]
    return struct.pack("<32e", *(n/512 for n in accumulator))*128


def verify_fixtures():
    for lane in range(8):
        assert (lane % 2)*4 + (lane // 2)*8 == SEQUENTIAL_SHIFTS[lane]
    byte_pair_checks = 0
    for pair in range(4):
        for weight_byte in range(256):
            weight = weight_byte << (8*pair)
            wp = repack_pair(weight, pair)
            for zero_byte in range(256):
                zero = zero_byte << (8*pair)
                zp = repack_pair(zero, pair)
                actual = (nibble(wp, 0)-nibble(zp, 0), nibble(wp, 16)-nibble(zp, 16))
                expected = (weight_byte % 16-zero_byte % 16, weight_byte // 16-zero_byte // 16)
                assert actual == expected
                byte_pair_checks += 1
    word = 0x00010020
    correct = [nibble(word, s) for s in (0, 4)]
    wrong = [nibble(word, s) for s in (0, 16)]
    assert correct == [0, 2] and wrong == [0, 1]
    for payload_fn, pack_count, rows, groups in (
        (dequant_payloads, 1, 256, 2), (gemv_payloads, 512, 4096, 32)
    ):
        seq = payload_fn()
        old = payload_fn(legacy=True)
        assert seq[2:] == old[2:] and seq[:2] != old[:2]
        for count, formula, new_data, old_data in zip((rows, groups), (_weights, _zeros), seq, old):
            for index in {0, count-1, count//2}:
                for p in {0, pack_count-1}:
                    logical = formula(index, p % 4)
                    offset = (index*pack_count+p)*4
                    for blob, shifts in ((new_data, SEQUENTIAL_SHIFTS), (old_data, LEGACY_SHIFTS)):
                        word_at = struct.unpack_from("<I", blob, offset)[0]
                        assert tuple(nibble(word_at, s) for s in shifts) == logical
    return {
        "layout": {"baseline": list(LEGACY_SHIFTS), "sequential": list(SEQUENTIAL_SHIFTS)},
        "exhaustive_byte_pair_checks": byte_pair_checks,
        "counterexample": {"weight": hex(word), "zero": 0, "pair": 0, "correct": correct, "old_spacing": wrong},
        "gemv": {"rows": list(GEMV_ROWS), "expected_sha256": {n: sha256(gemv_expected(n)).hexdigest() for n in GEMV_ROWS}},
        "dequant": {"rows": list(DEQUANT_ROWS), "expected_sha256": {n: sha256(dequant_expected(n)).hexdigest() for n in DEQUANT_ROWS}},
    }


def write_case(root, out, source, transform):
    template = (root/source/"source.mlir").read_text(encoding="utf-8")
    contract = (root/source/"contract.json").read_bytes()
    # Verify we are copying a stand-alone program contract before materializing.
    if json.loads(contract).get("schema") not in {"kcert.program-contract/v1", "kcert.source-contract/v1"}:
        raise ValueError(f"unexpected contract schema in {source}")
    out.mkdir(parents=True)
    (out/"source.mlir").write_text(transform(template), encoding="utf-8")
    (out/"contract.json").write_bytes(contract)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--root", type=Path, default=Path.cwd(), help="KCert repository")
    parser.add_argument("--out", type=Path, required=True, help="unused output directory")
    args = parser.parse_args()
    if args.out.exists():
        parser.error(f"output already exists: {args.out}")
    cases = verify_fixtures()
    write_case(args.root, args.out/"gemv", GEMV, sequential_gemv)
    write_case(args.root, args.out/"dequant", DEQUANT, lambda source: paired_dequant(source, SEQUENTIAL_SHIFTS))
    write_case(args.root, args.out/"controls/dequant", DEQUANT, lambda source: paired_dequant(source, LEGACY_SHIFTS))
    (args.out/"cases.json").write_text(json.dumps(cases, indent=2)+"\n", encoding="utf-8")
    print(f"PASS  {cases['exhaustive_byte_pair_checks']} exhaustive byte-pair checks; inputs: {args.out}")


if __name__ == "__main__":
    main()
