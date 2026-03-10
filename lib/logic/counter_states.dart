class CounterStates {
  int count;

  CounterStates(this.count);

  bool get isEven => count % 2 == 0;

  @override
  String toString() {
    return 'CounterStates(count: $count, isEven: $isEven)';
  }
}
