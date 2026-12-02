# https://adventofcode.com/2026/day/3
# 


def count_squares(forest: List[List[Bool]]) -> Int:
    var points: List[Tuple[Int, Int]] = []
    for y in range(len(forest)):
        for x in range(len(forest[y])):
            if forest[y][x]:
                points.append((x, y))

    var total_sides = 0
    for a in range(len(points)):
        var x = points[a][0]
        var y = points[a][1]
        for b in range(a + 1, len(points)):
            var other_x = points[b][0]
            var other_y = points[b][1]
            var dx = other_x - x
            var dy = other_y - y
            for direction in [-1, 1]:
                var third_x = x - direction * dy
                var third_y = y + direction * dx
                var fourth_x = other_x - direction * dy
                var fourth_y = other_y + direction * dx
                if third_y < 0 or third_y >= len(forest):
                    continue
                if fourth_y < 0 or fourth_y >= len(forest):
                    continue
                if third_x < 0 or third_x >= len(forest[third_y]):
                    continue
                if fourth_x < 0 or fourth_x >= len(forest[fourth_y]):
                    continue
                if forest[third_y][third_x] and forest[fourth_y][fourth_x]:
                    total_sides += 1

    return total_sides // 4


def main() raises:
    with open("day03/input.txt", "r") as f:
        var lines = f.read().strip().split('\n')
        var forest: List[List[Bool]] = []
        for line in lines:
            var to_append: List[Bool] = []
            for char in String(line).graphemes():
                if String(char) == '#':
                    to_append.append(True)
                else:
                    to_append.append(False)
            forest.append(to_append^)

        print(count_squares(forest))
