# https://adventofcode.com/2026/day/4
# 01:36:52

from pycollections import variadic_prod


def main() raises:
    var total = 0
    var colours = ["r", "o", "y", "g", "b", "v"]
    # var colours_no = len(colours)
    var WILDCARD = "?"
    with open("day04/input.txt", "r") as f:
        var lines = f.read().strip().split('\n')
        for line in lines:
            var to_append: List[String] = []
            var instr_len = 0
            for char in String(line).strip(WILDCARD).graphemes():
                to_append.append(String(char))
                instr_len += 1
            if not instr_len:
                total += 1
            for subtotal in range(1, instr_len):  # TODO: switch nested loops hierarchy
                var found = False
                var wildcard_count = to_append.count(WILDCARD)

                var to_permute: List[Array[String, 6]] = []  # TODO: colours_no comptime var
                for _ in range(wildcard_count):
                    to_permute.append(colours.copy())
                var rows = variadic_prod(to_permute)

                for clr_tuple in rows:
                    var new = to_append.copy()
                    for clr in clr_tuple:
                        var idx = new.index(WILDCARD)
                        new[idx] = clr
                    if List(new[:subtotal]) * (instr_len // subtotal) + List(new[:(instr_len % subtotal)]) == new:
                        found = True
                        break
                if found:
                    total += subtotal
                    break
            else:
                total += instr_len

    print(total)
