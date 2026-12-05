"""Minimal parallel iteration over owned lists.

Example:
    ```mojo
    from rayon.prelude import ParallelList

    def show(value: Int):
        print(value)

    var values: List[Int] = [1, 2, 3]
    ParallelList(values^).into_par_iter().for_each(show)
    ```

Callbacks can run simultaneously and in any order. They must not raise and
must synchronize access to shared mutable state.
"""

from max.algorithm import parallelize


trait ParallelIterator:
    """A collection of values that can be processed in parallel."""

    comptime Item: Copyable & Deinitable

    def for_each[F: def(Self.Item) -> None](self, func: F):
        """Call a non-raising function once per item, in unspecified order."""
        ...


trait IntoParallelIterator:
    """A value that can be converted into a parallel iterator."""

    comptime Iter: ParallelIterator

    def into_par_iter(var self) -> Self.Iter:
        ...


@fieldwise_init
struct ParallelList[T: Copyable & Deinitable](
    IntoParallelIterator, ParallelIterator
):
    """An owned list whose elements can be processed in parallel.

    Each callback receives a copy of an element. Copies of elements and all
    callback captures must be safe to access concurrently. Synchronize shared
    mutable state; Mojo does not check this for the callback.
    """

    comptime Item = Self.T
    comptime Iter = Self

    var values: List[Self.T]

    def into_par_iter(var self) -> Self:
        return self^

    def for_each[F: def(Self.Item) -> None](self, func: F):
        """Run func on every item and wait for all calls to finish."""

        def run(index: Int) {imm self, imm func}:
            func(self.values[index].copy())

        parallelize(run, len(self.values))
