import 'package:bloc_cleancode_sample/core/utils/result.dart';

abstract class UseCase<T, Params> {
  Future<Result<T>> call(Params params);
}
