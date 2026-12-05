# https://adventofcode.com/2026/day/5
# 02:36:10

from std.collections import Set


def main() raises:
    var total = 0
    var START = 0
    var UPPER = 10000
    var cache: Dict[Int, Set[Int]] = {}
    var ops: Dict[String, List[Int]] = {"mul": [], "div": [], "append": []}
    var replaces: List[Tuple[String, String]] = []
    with open("day05/input.txt", "r") as f:
        var bttns = f.read().strip().strip(']').strip('[]').split('] [')
        for bttn in bttns:
            var chars = List(bttn.graphemes())
            if bttn.startswith('*'):
                ops["mul"].append(Int("".join(chars[1:])))
            elif bttn.startswith('/'):
                ops["div"].append(Int("".join(chars[1:])))
            elif '->' in bttn:
                var after = bttn.split("->")
                replaces.append((String(after[0]), String(after[1])))
            elif String(bttn) in ["oct", "bksp"]:
                pass
            else:
                ops["append"].append(Int(bttn))
        
        var stack: List[Int] = [START]
        while stack:
            var state = stack.pop()
            if cache.get(state):
                continue
            # First the 2 ops (backspace, oct), that are not stored anywhere
            stack.append((state - (state % 10)) // 10)
            var after = String(oct(state).lstrip("0o"))
            if after != '':
                var int_after = Int(after)
                if int_after < UPPER:
                    stack.append(int_after)
            # rest of ops
            for op in replaces:
                stack.append(Int(String(state).replace(op[0], op[1])))
            for op in ops["mul"]:
                var after = state * op
                if after < UPPER:
                    stack.append(after)
            for op in ops["div"]:
                var after = state // op
                stack.append(after)
            for op in ops["append"]:
                if state // 1000 == 0:
                    var after = state * 10 + op
                    stack.append(after)
            cache[state] = Set(stack)

        for key in cache.keys():
            total += key
        print(total)
