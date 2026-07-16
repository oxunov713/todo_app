/// Base contract for a single-purpose use case.
abstract class UseCase<Type, Params> {
  Future<Type> call(Params params);
}

/// Marker used when a use case does not need parameters.
class NoParams {
  const NoParams();
}
