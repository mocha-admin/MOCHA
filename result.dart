sealed class Result<T> {
  const Result();
  R when<R>({required R Function(T) ok, required R Function(Object) err}) {
    if (this is Ok<T>) return ok((this as Ok<T>).value);
    return err((this as Err<T>).error);
  }
}

class Ok<T> extends Result<T> {
  const Ok(this.value);
  final T value;
}

class Err<T> extends Result<T> {
  const Err(this.error);
  final Object error;
}
