
def index[T: Equatable & Deinitable](lst: Array[T, _], item: T) -> Optional[Int]:
    for idx, val in enumerate(lst):
        if val == item:
            return Optional(idx)
    return Optional[Int](None)
