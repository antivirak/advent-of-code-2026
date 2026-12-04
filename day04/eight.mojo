# https://adventofcode.com/2026/day/4
# 08:32:44

from std.collections import Set


def main() raises:
    var WILDCARD = "?"
    with open("day04/input.txt", "r") as f:
        var line: List[String] = []
        for char in f.read().strip().strip(WILDCARD).replace('\n', '').graphemes():
            line.append(String(char))
        # trivial case:
        # if len(Set(line) - Set(WILDCARD)) < 2:
        #     print(1)
        #     return

        var line_len = len(line)
        for block_len in range(3, line_len):
            var block = line[:block_len]
            var is_match = True
            for offset in range(block_len, line_len - block_len, block_len):
                # First idea was some kind of alignment - split to increasingly long blocks and find best alignment (smallest char distance, where wildcard has 0 distance from anything)
                # The idea now is to assume the wildcard values one by one as they need to be some val eventually
                # my input starts with "v?", test input with "rro"
                var next_block = line[offset:offset + block_len]
                for idx in range(block_len):
                    if block[idx] != next_block[idx] and block[idx] != WILDCARD and next_block[idx] != WILDCARD:
                        is_match = False
                        # print("".join(block), "cannot be resulting period(", block_len, "); differing in:")
                        # print("".join(next_block), "count", count)
                        # print()
                        break
                if not is_match:
                    break
            if is_match:
                # print("Smallest period:", block)
                print(block_len)  # result
                return
