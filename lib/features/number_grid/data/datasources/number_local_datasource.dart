abstract class NumberLocalDataSource {
  List<int> generateSequence(int start, int end);
}

class NumberLocalDataSourceImpl implements NumberLocalDataSource {
  @override
  List<int> generateSequence(int start, int end) {
    if (start > end) return [];
    return List<int>.generate(end - start + 1, (index) => start + index);
  }
}
