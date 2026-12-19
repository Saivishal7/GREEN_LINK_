import 'app_error.dart';

/// Represents the outcome of a repository call.
sealed class DataResult<T> {
  const DataResult();

  bool get isSuccess => this is DataSuccess<T>;
  bool get isFailure => this is DataFailure<T>;
}

final class DataSuccess<T> extends DataResult<T> {
  final T data;
  const DataSuccess(this.data);
}

final class DataFailure<T> extends DataResult<T> {
  final AppError error;
  const DataFailure(this.error);
}

/// Reusable async UI state for loading, empty, error, and loaded views.
enum AsyncLoadStatus {
  idle,
  loading,
  loaded,
  empty,
  error,
}

class AsyncViewState<T> {
  final AsyncLoadStatus status;
  final T? data;
  final AppError? error;

  const AsyncViewState._({
    required this.status,
    this.data,
    this.error,
  });

  const AsyncViewState.idle() : this._(status: AsyncLoadStatus.idle);
  const AsyncViewState.loading() : this._(status: AsyncLoadStatus.loading);
  const AsyncViewState.empty() : this._(status: AsyncLoadStatus.empty);
  const AsyncViewState.loaded(T data)
      : this._(status: AsyncLoadStatus.loaded, data: data);
  const AsyncViewState.error(AppError error)
      : this._(status: AsyncLoadStatus.error, error: error);
}

