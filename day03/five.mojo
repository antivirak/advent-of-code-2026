# https://adventofcode.com/2026/day/3
# 00:45:58

def span_to_str(line: StringSpan) -> List[String]:
    var graphemes = line.graphemes()
    comptime Grapheme = type_of(graphemes).Element
    return List(
        map[lambda (x: Grapheme) -> String: String(x)](graphemes)
    )


def build_forest[TOrigin: ImmOrigin](lines: List[StringSpan[TOrigin]]) -> List[List[String]]:
    comptime LineType = type_of(lines[0])
    return List(
        map[lambda (line: LineType) -> List[String]: span_to_str(line)](lines)
    )


def main() raises:
    var total = 0
    comptime TREE = "#"
    with open("day03/input.txt", "r") as f:
        # NOTE: no (list) comprehensions. Or?? mojolang.org/docs/reference/expressions
        # var forest = [List(String(line).graphemes()) for line in f.read().strip().split('\n')]
        # inline lambda throws aliasing mut and imm pointer to origin
        var forest = build_forest(f.read().strip().split('\n'))
        var forest_len = len(forest)

        for i in range(forest_len - 1):  # assume square
            for j in range(forest_len - 1):
                if forest[j][i] != TREE:
                    continue
                for diff in range(1, forest_len - max(i, j)):
                    var offsets = [
                        [diff + i, diff + j],
                        [i, diff + j],
                        [diff + i, j],
                    ]
                    var increment = True
                    for offset in offsets:
                        if forest[offset[1]][offset[0]] != TREE:
                            increment = False
                            break
                    if increment:
                        total += 1

    print(total)
