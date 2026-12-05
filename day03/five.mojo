# https://adventofcode.com/2026/day/3
# 00:45:58

from std.algorithm import map  # this is SIMD map


def main() raises:
    var total = 0
    with open("day03/input.txt", "r") as f:
        # NOTE: no (list) comprehensions
        # var forest = [List(String(line).graphemes()) for line in f.read().strip().split('\n')]
        var lines = f.read().strip().split('\n')
        var forest_len = len(lines)
        var forest: List[List[String]] = []
        for line in lines:
            # forest.append(List(String(line).graphemes()))
            # lambda (in normal map[lambda (x: _) -> String: String(x)](iterable) ) needs explicit param type

            var to_append_refs = List(String(line).graphemes())
            var to_append = List[String](length=forest_len, fill="")  # assume square
            def to_string(idx: Int) {mut}:
                to_append[idx] = String(to_append_refs[idx])
            map(forest_len, to_string)
            forest.append(to_append^)

        for i in range(forest_len - 1):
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
