import '../../domain/repositories/number_repository.dart';
import '../datasources/number_local_datasource.dart';

class NumberRepositoryImpl implements NumberRepository {
  final NumberLocalDataSource localDataSource;

  NumberRepositoryImpl({required this.localDataSource});

  @override
  List<int> getNumbers({int start = 1, int end = 100}) {
    return localDataSource.generateSequence(start, end);
  }
}
