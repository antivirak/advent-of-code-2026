# https://adventofcode.com/2026/day/5
# 01:59:07

from std.collections import Set


# we'll cache by having hashmap, storing current display state, leading to next state
def main() raises:
    var total = Set[Int]()
    var START = 0
    var cache: Dict[Int, Set[Int]] = {}
    var ops: Dict[String, List[Int]] = {"mul": [], "div": [], "append": []}
    var replaces: List[Tuple[String, String]] = []
    var states = Array[List[Int], 3]()
    var clicks = len(states)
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
                # ops["replace"].append()
            elif String(bttn) in ["oct", "bksp"]:
                pass
            else:
                ops["append"].append(Int(bttn))
        
        var state = START
        for op in replaces:
            states[0].append(Int(String(state).replace(op[0], op[1])))
        for op in ops["append"]:
            var after = state * 10 + op
            states[0].append(after)
        cache[state] = Set(states[0])
        states[0] = List(cache[state])

        for count in range(1, clicks):
            for state in states[count - 1]:
                if cache.get(state):
                    print(state, "cached")
                    continue
                # First the 2 ops (backspace, oct), that are not stored anywhere
                states[count].append((state - (state % 10)) // 10)
                states[count].append(Int(oct(state).lstrip("0o")))
                for op in replaces:
                    states[count].append(Int(String(state).replace(op[0], op[1])))
                for op in ops["mul"]:
                    var after = state * op
                    states[count].append(after)
                for op in ops["div"]:
                    var after = state // op
                    states[count].append(after)
                for op in ops["append"]:
                    var after = state * 10 + op
                    states[count].append(after)
                # couldhave used set rightaway, but I already use .append List API
                cache[state] = Set(states[count])
                states[count] = List(cache[state])
                # Drop states[count-1]?
        for key in cache.keys():
            total = total.union(cache[key])
        var total_value = 0
        var total_lst = List(total)
        sort(total_lst)
        for item in total_lst:
            total_value += item

        print(total_value)
