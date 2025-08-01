abstract class BlocState {

  const BlocState({
    this.isLoading = false,
    this.tag,
    this.error,
    this.errorTag,
  });

  final bool isLoading;
  final Object? tag;
  final Object? error;
  final Object? errorTag;

  bool get hasError => error != null;

  bool hasTaggedError(Object? tag,) => hasError && errorTag == tag;

  StackTrace? get stackTrace {
    final err = error;
    if (err is Error) {
      return err.stackTrace;
    }
    return null;
  }
}