# https://adventofcode.com/2026/day/1
# 00:20:53 / 00:21:49

# from std.python import Python
# Python.list(1, 2, 3)
# from std.collections.dict import DictEntry  # SwissTableEntry

def descending(a: Tuple[UInt32, String], b: Tuple[UInt32, String]) capturing -> Bool:
    return a[0] > b[0]


def main() raises:
    var counts: Dict[String, UInt32] = {}
    with open("day01/input.txt", "r") as f:
        var lines = f.read().strip().split('\n')
        for line in lines:
            var deref = String(line)
            counts[deref] = counts.get(deref, 0) + 1  # .or_else(0)
            # var item = counts.setdefault(deref, 1)  # get or insert and get

    var v: List[Tuple[UInt32, String]] = []
    for item in counts.items():
        v.append((item.value, item.key))

    var res: Int = 1
    sort(v, descending)
    for count, item in enumerate(v):
        res *= Int(item[1])  # atol()
        if count == 2:
            break
    print(res)

    res = 1
    sort(v)
    for count, item in enumerate(v):
        res *= Int(item[1])
        if count == 2:
            break

    print(res)
