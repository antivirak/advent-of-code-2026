
from std.itertools import product


def variadic_prod(to_permute: List[Array[String, 6]]) raises -> List[List[String]]:
    """itertools.product with variadic number of iterables on input."""
    # TODO: generic
    # TODO: pointers?
    var rows: List[List[String]] = []
    var wildcard_count = len(to_permute)
    if wildcard_count == 0:
        rows.append(List[String]())
    elif wildcard_count == 1:
        for a in to_permute[0]:
            rows.append([a.copy()])
    elif wildcard_count == 2:
        for a, b in product(to_permute[0].copy(), to_permute[1].copy()):
            rows.append([a.copy(), b.copy()])
    elif wildcard_count == 3:
        for a, b, c in product(to_permute[0].copy(), to_permute[1].copy(), to_permute[2].copy()):
            rows.append([a.copy(), b.copy(), c.copy()])
    elif wildcard_count == 4:
        for a, b, c, d in product(
            to_permute[0].copy(), to_permute[1].copy(), to_permute[2].copy(), to_permute[3].copy()
        ):
            rows.append([a.copy(), b.copy(), c.copy(), d.copy()])
    elif wildcard_count == 5:
        var first4 = product(
            to_permute[0].copy(), to_permute[1].copy(), to_permute[2].copy(), to_permute[3].copy()
        )
        for abcd, e in product(first4, to_permute[4]):
            rows.append([abcd[0].copy(), abcd[1].copy(), abcd[2].copy(), abcd[3].copy(), e.copy()])
    elif wildcard_count == 6:
        var first4 = product(
            to_permute[0].copy(), to_permute[1].copy(), to_permute[2].copy(), to_permute[3].copy()
        )
        for abcd, e, f in product(first4, to_permute[4].copy(), to_permute[5].copy()):
            rows.append([abcd[0].copy(), abcd[1].copy(), abcd[2].copy(), abcd[3].copy(), e.copy(), f.copy()])
    else:
        raise Error("product_dispatch supports at most 6 to_permute, found: ", wildcard_count)
    
    return rows^
