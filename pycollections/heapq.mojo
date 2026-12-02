# MIT License

# Copyright (c) 2024 Sebastian Szymański

# Permission is hereby granted, free of charge, to any person obtaining a copy
# of this software and associated documentation files (the "Software"), to deal
# in the Software without restriction, including without limitation the rights
# to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
# copies of the Software, and to permit persons to whom the Software is
# furnished to do so, subject to the following conditions:

# The above copyright notice and this permission notice shall be included in all
# copies or substantial portions of the Software.

# THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
# IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
# FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
# AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
# LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
# OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
# SOFTWARE.

"""Defines the heapq functionalities, which mimic the Python module.

```mojo
from pycollections import heapq

var heap: List[Int] = [3, 2, 1]
heapq.heapify(heap)
for e in heap:
    print(e)
# 1,2,3

heapq.heappush(heap, 0)
for e in heap:
    print(e)
# 0,1,3,2

var smallest = heapq.heappop(heap)
if smallest:  # optional
    print(smallest.take())
```
"""

from std.collections import Optional


comptime OrderedCollectionElement = Deinitable & ImplicitlyCopyable & Comparable


def heappush[T: OrderedCollectionElement](mut array: List[T], value: T):
    """
    Pushes the element onto the heap.

    This function modifies the heap in-place to maintain the structure and
    order properties.

    Parameters:
        T: The type of elements in the list.

    Args:
        array: A reference to the List, which resembles the heap.
        value: Value to be pushed.
    """
    array.append(value)
    var index = len(array) - 1  # last elem idx
    var parent_index = (index - 1) // 2

    while index > 0 and value < array[parent_index]:
        array[index] = array[parent_index]
        index = parent_index
        parent_index = (index - 1) // 2

    array[index] = value


def heappop[T: OrderedCollectionElement](mut array: List[T]) -> Optional[T]:
    """
    Removes and returns the smallest element from the heap.

    This function modifies the heap in-place to maintain the structure and
    order properties.

    Parameters:
        T: The type of elements in the list.

    Args:
        array: A reference to the List, which resembles the heap.

    Returns:
        An `Optional[T]` - if the array is empty returns None.
        Else the smallest element is removed and the array is
        updated.
    """
    if not array:
        return Optional[T](None)

    var to_return = array[0]
    var last = array.pop()
    if array:
        array[0] = last
        _percolate_down(array, 0)

    return to_return
    # TODO: or return last; and to_return only in the branch? Is it the same?


def _percolate_down[
    T: OrderedCollectionElement
](mut array: List[T], index: Int):
    var idx = index  # Make explicit copy to prevent mutability issues
    var value = array[idx]
    var array_len = len(array)

    # Bubble up the smaller child until hitting a leaf
    while True:
        var left_child_idx = (2 * idx) + 1
        # Set childpos to index of smaller child
        var right_child_idx = left_child_idx + 1

        # No left child -> no right child either -> leaf node
        if left_child_idx >= array_len:
            break

        # Find index of smaller child
        var smaller_child_idx = right_child_idx if (
            right_child_idx < array_len
            and array[right_child_idx] < array[left_child_idx]
        ) else left_child_idx

        if not(value > array[smaller_child_idx]):
            break  # Already balanced
        array[idx] = array[smaller_child_idx]
        idx = smaller_child_idx

    array[idx] = value


def heapify[T: OrderedCollectionElement](mut array: List[T]):
    """
    Transform the list into a heap, in-place, in linear time.

    This function modifies the list in-place to satisfy the heap property,
    ensuring that for every node `i` other than the root, the value of `i`
    is greater than or equal to the value of its parent.

    Parameters:
        T: The type of elements in the list.

    Args:
        array: A reference to the List, which will be transformed into a heap.
    """
    for idx in range(len(array) - 1, -1, -1):
        _percolate_down(array, idx)


def heapreplace[T: OrderedCollectionElement](mut heap: List[T], item: T) raises -> T:
    """Pop and return the current smallest value, and add the new item.

    This is more efficient than heappop() followed by heappush(), and can be
    more appropriate when using a fixed-size heap.  Note that the value
    returned may be larger than item!  That constrains reasonable uses of
    this routine unless written as part of a conditional replacement:

        if item > heap[0]:
            item = heapreplace(heap, item)
    """
    var returnitem = heap[0]  # raises appropriate IndexError if heap is empty
    heap[0] = item
    _percolate_down(heap, 0)

    return returnitem


def heappushpop[T: OrderedCollectionElement](mut heap: List[T], item: T) -> T:
    """Fast version of a heappush followed by a heappop."""
    if heap and heap[0] < item:
        item, heap[0] = heap[0], item
        _percolate_down(heap, 0)

    return item


def _siftdown_max[T: OrderedCollectionElement](heap: List[T], startpos: Int, pos: Int):
    """Maxheap variant of _siftdown"""
    var newitem = heap[pos]
    # Follow the path to the root, moving parents down until finding a place newitem fits
    while pos > startpos:
        var parentpos = (pos - 1) >> 1  # TODO: check shift
        var parent = heap[parentpos]
        if not(parent < newitem):
            break
        heap[pos] = parent
        pos = parentpos
    heap[pos] = newitem


def _siftup_max[T: OrderedCollectionElement](mut heap: List[T], pos: Int):
    """Maxheap variant of _siftup (_percolate_down)"""
    var endpos = len(heap)
    var startpos = pos
    var newitem = heap[pos]
    # Bubble up the larger child until hitting a leaf.
    var childpos = 2 * pos + 1  # leftmost child position
    while childpos < endpos:
        # Set childpos to index of larger child.
        var rightpos = childpos + 1
        if rightpos < endpos and not heap[rightpos] < heap[childpos]:
            childpos = rightpos
        # Move the larger child up.
        heap[pos] = heap[childpos]
        pos = childpos
        childpos = 2 * pos + 1
    # The leaf at pos is empty now.  Put newitem there, and bubble it up
    # to its final resting place (by sifting its parents down).
    heap[pos] = newitem
    _siftdown_max(heap, startpos, pos)


def heappop_max[T: OrderedCollectionElement](mut heap: List[T]) raises -> T:
    """Maxheap version of a heappop."""
    var lastelt = heap.pop()  # raises IndexError if heap is empty
    if heap:
        var returnitem = heap[0]
        heap[0] = lastelt
        _siftup_max(heap, 0)
        return returnitem

    return lastelt


def heapreplace_max[T: OrderedCollectionElement](heap: List[T], item: T) raises -> T:
    """Maxheap version of a heappop followed by a heappush."""
    var returnitem = heap[0]  # raises IndexError if heap is empty
    heap[0] = item
    _siftup_max(heap, 0)

    return returnitem


def heappush_max[T: OrderedCollectionElement](mut heap: List[T], item: T):
    """Maxheap version of a heappush."""
    heap.append(item)
    _siftdown_max(heap, 0, len(heap) - 1)


def heappushpop_max[T: OrderedCollectionElement](mut heap: List[T], item: T):
    """Maxheap fast version of a heappush followed by a heappop."""
    if heap and item < heap[0]:
        item, heap[0] = heap[0], item
        _siftup_max(heap, 0)

    return item


def heapify_max[T: OrderedCollectionElement](mut x: List[T]):
    """Transform list into a maxheap, in-place, in O(len(x)) time."""
    var n = len(x)
    for i in reversed(range(n // 2)):
        _siftup_max(x, i)


def _siftdown[T: OrderedCollectionElement](mut heap: List[T], startpos: Int, pos: Int):
    var newitem = heap[pos]
    # Follow the path to the root, moving parents down until finding a place newitem fits
    while pos > startpos:
        var parentpos = (pos - 1) >> 1  # TODO
        var parent = heap[parentpos]
        if not(newitem < parent):
            break
        heap[pos] = parent
        pos = parentpos
    heap[pos] = newitem


# def merge() TODO: generator (yield)


def nsmallest(n, iterable, key=None):
    """Find the n smallest elements in a dataset.

    Equivalent to:  sorted(iterable, key=key)[:n]
    """
    # Short-cut for n==1 is to use min()
    if n == 1:
        var it = iter(iterable)
        # sentinel = object()
        result = min(it, key=key)  # , default=sentinel
        # return [] if result is sentinel else [result]
        return [result]

    # When n>=size, it's faster to use sorted()
    var size = len(iterable)
    if n >= size:
        return sorted(iterable, key=key)

    # When key is none, use simpler decoration
    if key is None:
        var it = iter(iterable)
        # put the range(n) first so that zip() doesn't
        # consume one too many elements from the iterator
        var result = [(elem, i) for i, elem in zip(range(n), it)]
        if not result:
            return result
        heapify_max(result)
        var top = result[0][0]
        var order = n
        var _heapreplace = heapreplace_max
        for elem in it:
            if elem < top:
                _heapreplace(result, (elem, order))
                top = result[0][0]
                order += 1
        result.sort()
        return [elem for (elem, order) in result]

    # General case, slowest method
    var it = iter(iterable)
    var result = [(key(elem), i, elem) for i, elem in zip(range(n), it)]
    if not result:
        return result
    heapify_max(result)
    var top = result[0][0]
    var order = n
    var _heapreplace = heapreplace_max
    for elem in it:
        k = key(elem)
        if k < top:
            _heapreplace(result, (k, order, elem))
            top = result[0][0]
            order += 1
    result.sort()
    return [elem for (k, order, elem) in result]


def nlargest(n, iterable, key=None):
    """Find the n largest elements in a dataset.

    Equivalent to:  sorted(iterable, key=key, reverse=True)[:n]
    """
    # Short-cut for n==1 is to use max()
    if n == 1:
        # TODO: do not iter (and not support generator)?
        var it = iter(iterable)
        return [max(it, key=key)]

    # When n>=size, it's faster to use sorted()
    var size = len(iterable)
    if n >= size:
        return sorted(iterable, key=key, reverse=True)

    # When key is none, use simpler decoration
    if key is None:
        var it = iter(iterable)
        var result = [(elem, i) for i, elem in zip(range(0, -n, -1), it)]
        if not result:
            return result
        heapify(result)
        var top = result[0][0]
        var order = -n
        var _heapreplace = heapreplace
        for elem in it:
            if top < elem:
                _heapreplace(result, (elem, order))
                top = result[0][0]
                order -= 1
        result.sort(reverse=True)
        return [elem for (elem, order) in result]

    var it = iter(iterable)
    var result = [(key(elem), i, elem) for i, elem in zip(range(0, -n, -1), it)]
    if not result:
        return result
    heapify(result)
    var top = result[0][0]
    var order = -n
    var _heapreplace = heapreplace
    for elem in it:
        k = key(elem)
        if top < k:
            _heapreplace(result, (k, order, elem))
            top = result[0][0]
            order -= 1
    result.sort(reverse=True)
    return [elem for (k, order, elem) in result]
