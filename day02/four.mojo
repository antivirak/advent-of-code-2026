# https://adventofcode.com/2026/day/2
# 01:03:44


def main() raises:
    var waypnts = {"r": 0, "o": 1, "y": 2, "g": 3, "b": 4, "v": 5}
    var waypnts_len = len(waypnts)
    var total = 0
    var counts: Dict[String, Int] = {}  # From day one
    with open("day02/input.txt", "r") as f:
        var prg = List(String(f.read().strip()).graphemes())
        for count in range(len(prg)):
            var instr = String(prg[count])
            counts[instr] = counts.get(instr, 0) + 1
        var last_instr = "r"
        for instr in ["r", "v", "b", "g", "y", "o"]:
            var diff = waypnts[instr] - waypnts[last_instr]
            diff = (waypnts_len - diff) % waypnts_len
            if counts.get(instr, 0):
                total += counts[instr] * waypnts_len - diff
                last_instr = instr

    print(total)
