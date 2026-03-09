import 'package:grpc/grpc.dart';
import 'package:grpc_example/generated/grpcbin.pbgrpc.dart';
import 'package:grpc_example/services/igrpc_service.dart';

class GrpcService implements IGrpcService {
  late ClientChannel _channel;
  late GRPCBinClient _client;

  GrpcService() {
    _channel = ClientChannel(
      'gr476f2df597cb.free.beeceptor.com',
      options: const ChannelOptions(
        credentials: ChannelCredentials.secure(),
      ),
    );

    _client = GRPCBinClient(_channel);
  }

  // Example helper for server streaming
  Stream<DummyMessage> callStream(String functionName, DummyMessage request) {
    switch (functionName) {
      case 'dummyServerStream':
        return _client.dummyServerStream(request);
      case 'dummyBidirectionalStream':
        return _client.dummyBidirectionalStreamStream(Stream.value(request));
      default:
        throw ArgumentError('Unknown streaming gRPC function: $functionName');
    }
  }

  // Dispose channel
  @override
  Future<void> dispose() async {
    await _channel.shutdown();
  }

  @override
  Future<TResponse> call<TRequest, TResponse>({
    required String functionName,
    required TRequest request,
  }) async {
    switch (functionName) {
      case 'dummyUnary':
        final res = await _client.dummyUnary(request as DummyMessage);
        return res as TResponse;

      case 'dummyServerStream':
      // For streaming, you may wrap the stream in a helper
        throw UnimplementedError(
            'Use callStream for streaming methods instead');

      case 'dummyClientStream':
      // Wrap a helper function for client-stream
        throw UnimplementedError(
            'Use callClientStream for client-streaming methods');

      case 'dummyBidirectionalStream':
        throw UnimplementedError(
            'Use callBidiStream for bidi-streaming methods');

      default:
        throw ArgumentError('Unknown gRPC function: $functionName');
    }
  }
}
