import '../error/failures.dart';

// Result wrapper for handling success and error states
class Result<T> {
  final T? data;
  final Failure? failure;

  const Result._({this.data, this.failure});

  // Create success result
  factory Result.success(T data) => Result<T>._(data: data);

  // Create error result
  factory Result.error(Failure failure) => Result<T>._(failure: failure);

  // Check if result is successful
  bool get isSuccess => data != null;

  // Check if result is error
  bool get isError => failure != null;

  // Pattern matching for result handling
  R fold<R>({
    required R Function(Failure failure) onError,
    required R Function(T data) onSuccess,
  }) {
    if (isSuccess) {
      return onSuccess(data as T);
    } else {
      return onError(failure!);
    }
  }
}
