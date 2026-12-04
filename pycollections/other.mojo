
from std.itertools import product


def variadic_prod[T: IterableOwned & Copyable](
    ref to_permute: List[T],
) -> List[List[T.IteratorOwnedType.Element]] where conforms_to(
    T.IteratorOwnedType.Element, Copyable & Deinitable
):
    """Return the Cartesian product of a runtime number of iterable pools.

    Pools must be copyable owned iterables with copyable elements. The result
    is materialized as lists of elements, including one empty list for zero
    pools. An empty pool makes the result empty.
    """
    comptime Element = T.IteratorOwnedType.Element
    var rows = List[List[Element]]()
    rows.append(List[Element]())

    for pool in to_permute:
        var values = List[Element]()
        for value in pool.copy():
            values.append(value.copy())

        var expanded = List[List[Element]]()
        for row in rows:
            for value in values:
                var combination = row.copy()
                combination.append(value.copy())
                expanded.append(combination^)
        rows = expanded^

    return rows^
