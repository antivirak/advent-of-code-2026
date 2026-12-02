from std.testing import assert_equal, assert_false, assert_true

from pycollections import heapq


@fieldwise_init
struct Number(heapq.OrderedCollectionElement):
    var value: Int

    def __lt__(self, other: Self) -> Bool:
        return self.value < other.value

    def __gt__(self, other: Self) -> Bool:
        return self.value > other.value


def main() raises:
    var empty = List[Number]()
    heapq.heapify(empty)
    assert_false(Bool(heapq.heappop(empty)))

    heapq.heappush(empty, Number(7))
    heapq.heapify(empty)
    var only = heapq.heappop(empty)
    assert_true(Bool(only))
    assert_equal(only.take().value, 7)
    assert_equal(len(empty), 0)

    var heap: List[Number] = [
        Number(9),
        Number(3),
        Number(5),
        Number(1),
        Number(3),
        Number(-2),
        Number(8),
    ]
    heapq.heapify(heap)
    heapq.heappush(heap, Number(0))
    var expected_values: List[Int] = [-2, 0, 1, 3, 3, 5, 8, 9]
    for expected in expected_values:
        var actual = heapq.heappop(heap)
        assert_true(Bool(actual))
        assert_equal(actual.take().value, expected)
    assert_false(Bool(heapq.heappop(heap)))

    var counts: List[Tuple[UInt32, String]] = [
        (UInt32(2), "9"),
        (UInt32(1), "7"),
        (UInt32(1), "3"),
    ]
    heapq.heapify(counts)
    var first = heapq.heappop(counts)
    assert_true(Bool(first))
    assert_equal(first.take()[1], "3")
    var second = heapq.heappop(counts)
    assert_true(Bool(second))
    assert_equal(second.take()[1], "7")
