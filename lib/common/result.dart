sealed class Result<Data> {
  const Result();
}

class Ok<Data> extends Result<Data> {
  const Ok(this.data);

  final Data data;
}

class Failure<Data> extends Result<Data> {
  const Failure(this.exception);

  final Exception exception; 
}
