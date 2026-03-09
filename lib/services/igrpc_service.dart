abstract class IGrpcService {
  /// Generic call function
  Future<TResponse> call<TRequest, TResponse>({
    required String functionName,
    required TRequest request,
  });

  Future<void> dispose();
}
