# https://adventofcode.com/2026/day/2
# 00:31:31


def main() raises:
    var waypnts = {"r": 0, "o": 1, "y": 2, "g": 3, "b": 4, "v": 5}
    var waypnts_len = len(waypnts)
    var total = 0
    with open("day02/input.txt", "r") as f:
        var prg = List(String(f.read().strip()).graphemes())
        var current_pos = 0
        for count in range(len(prg)):
            var instr = String(prg[count])
            var next_pos = waypnts[instr] - current_pos
            if next_pos <= 0:
                next_pos += waypnts_len
            total += next_pos
            current_pos = total % waypnts_len

    print(total)
