# https://adventofcode.com/2026/day/2
# 00:31:31

from aoclib import index


def main() raises:
    # var waypnts = {"r": 0, "o": 1, "y": 2, "g": 3, "b": 4, "v": 5}
    var waypnts = ["r", "o", "y", "g", "b", "v"]
    var waypnts_len = len(waypnts)
    var total = 0
    with open("day02/input.txt", "r") as f:
        var prg = List(String(f.read().strip()).graphemes())
        var current_pos = 0
        for count in range(len(prg)):
            var instr = String(prg[count])
            var next_pos: Int
            if case .Some(idx) = index(waypnts, instr):
                next_pos = idx - current_pos
            else:
                raise Error("Value not in list")
            if next_pos <= 0:
                next_pos += waypnts_len
            total += next_pos
            current_pos = total % waypnts_len

    print(total)
