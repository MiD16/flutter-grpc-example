import 'package:flutter/material.dart';
import 'package:grpc_example/services/grpc_service.dart';
import 'package:grpc_example/services/igrpc_service.dart';
import 'package:provider/provider.dart';
import 'generated/grpcbin.pbgrpc.dart';

void main() {
  runApp(Provider<IGrpcService>(
    create: (_) => GrpcService(),
    dispose: (_, service) => service.dispose(),
    child: const MyApp(),
  ));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'gRPCBin Flutter Demo',
      theme: ThemeData.dark(),
      home: const GrpcDemoPage(),
    );
  }
}

class GrpcDemoPage extends StatefulWidget {
  const GrpcDemoPage({super.key});

  @override
  State<GrpcDemoPage> createState() => _GrpcDemoPageState();
}

class _GrpcDemoPageState extends State<GrpcDemoPage> {
  final List<String> logs = [];

  void log(String msg) {
    setState(() => logs.add(msg));
  }

  @override
  Widget build(BuildContext context) {
    final grpcService = Provider.of<IGrpcService>(context, listen: false);
    return Scaffold(
      appBar: AppBar(title: const Text('gRPCBin Playground')),
      body: Column(
        children: [
          Wrap(
            spacing: 8,
            children: [
              ElevatedButton(
                onPressed: () async {
                  final input = DummyMessage()..fString = 'Hello Widget';
                  final output = await grpcService.call<DummyMessage, DummyMessage>(
                    functionName: 'dummyUnary',
                    request: input,
                  );

                  log('Got response: ${output.fString}');
                },
                child: const Text('Call gRPC'),
              ),
            ],
          ),
          const Divider(),
          Expanded(
            child: ListView.builder(
              itemCount: logs.length,
              itemBuilder: (_, i) => Text(logs[i]),
            ),
          ),
        ],
      ),
    );
  }
}