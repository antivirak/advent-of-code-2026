# https://adventofcode.com/2026/day/3
# 00:45:58


def main() raises:
    var total = 0
    with open("day03/input.txt", "r") as f:
        # var forest = [List(String(line).graphemes()) for line in f.read().strip().split('\n')]
        var lines = f.read().strip().split('\n')
        var forest_len = len(lines)
        var forest: List[List[String]] = []
        for line in lines:
            # forest.append(List(String(line).graphemes()))
            # lambda needs explicit param type
            # forest.append(List(map[lambda (x: _): String(x)](String(line).graphemes())))
            var to_append: List[String] = []
            for char in String(line).graphemes():
                to_append.append(String(char))
            forest.append(to_append^)

        for i in range(forest_len - 1):  # assume square
            for j in range(forest_len - 1):
                if String(forest[j][i]) != '#':
                    continue
                for diff in range(1, forest_len - max(i, j)):
                    var offsets = [
                        [diff + i, diff + j],
                        [i, diff + j],
                        [diff + i, j],
                    ]
                    var increment = True
                    for offset in offsets:
                        if String(forest[offset[1]][offset[0]]) != '#':
                            increment = False
                            break
                    if increment:
                        total += 1

    print(total)
