# https://adventofcode.com/2026/day/3
# 06:29:04


# The idea is to loop all possible squares and find if there are evenly spaced trees
# TODO: try parallelism in Mojo before it becomes more necessary in later puzzles,
# that I'll try to bruteforce before finding some clever algo
def main() raises:
    var total = 0
    with open("day03/input.txt", "r") as f:
        var lines = f.read().strip().split('\n')
        var forest_len = len(lines)
        var forest: List[List[Bool]] = []
        for line in lines:
            var to_append: List[Bool] = []
            for char in String(line).graphemes():
                if String(char) == '#':
                    to_append.append(True)
                else:
                    to_append.append(False)
            forest.append(to_append^)

        for line in forest:
            var line_str: List[String] = []
            for item in line:
                line_str.append('#' if item else '.')
        for i in range(forest_len - 1):  # assume square
            for j in range(forest_len - 1):
                for diff in range(1, forest_len - max(i, j)):
                    var offsets: List[Tuple[Int, Int]] = []  # perimeter points
                    for k in range(diff):
                        offsets.append((i + k, j))  # top
                    for k in range(diff):
                        offsets.append((i + diff, j + k))  # right
                    for k in range(diff):
                        offsets.append((i + diff - k, j + diff))  # bottom
                    for k in range(diff):
                        offsets.append((i, j + diff - k))

                    var true_positions: List[Int] = []
                    for k in range(len(offsets)):
                        if forest[offsets[k][1]][offsets[k][0]]:
                            true_positions.append(k)

                    var to_increment = 0
                    var len_true = len(true_positions)
                    if len_true == 4:
                        to_increment += 1

                        for k in range(3):
                            var next_position = true_positions[k + 1]

                            if next_position - true_positions[k] != diff:
                                to_increment = 0
                                break
                    elif len_true > 4:
                        # there are more than 4 '#'s in the loop.
                        # every evenly 'diff'-spaced sequence should bump the counter
                        # TODO: maybe we can get rid of code above
                        # NOTE: :len_true-3, not -4; I still need to check the fourth-from-last!
                        for pos in true_positions[:len_true - 3]:
                            var continue_outer = False
                            for k in range(1, 4):
                                var idx_idx = pos + k * diff
                                if idx_idx >= len(offsets):
                                    continue_outer = True
                                    break
                                var idx = offsets[idx_idx]
                                if not forest[idx[1]][idx[0]]:
                                    continue_outer = True
                                    break
                            if not continue_outer:
                                to_increment += 1
                    total += to_increment

    print(total)
