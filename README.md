# gRPC Example Flutter Application

A comprehensive Flutter application demonstrating gRPC integration with the gRPCBin service. This project showcases how to implement gRPC client functionality in Flutter using Protocol Buffers and the gRPC Dart package.

## Features

- **gRPC Client Integration**: Connects to gRPCBin service for testing gRPC functionality
- **Multiple gRPC Operations**: Supports unary, server streaming, client streaming, and bidirectional streaming
- **Protocol Buffer Integration**: Uses `.proto` files for service definitions and message types
- **Provider Pattern**: Implements dependency injection with the Provider package
- **Code Generation**: Automated gRPC Dart code generation from proto files
- **Dark Theme UI**: Modern Material Design with dark theme

## Project Structure

```
grpc_example/
├── lib/
│   ├── generated/          # Auto-generated gRPC Dart code
│   ├── services/           # gRPC service layer
│   │   ├── grpc_service.dart      # gRPC service implementation
│   │   └── igrpc_service.dart     # gRPC service interface
│   └── main.dart           # Application entry point
├── protos/                 # Protocol Buffer definitions
│   ├── grpcbin.proto       # gRPCBin service definition
│   └── file_service.proto  # File service definition
├── tool/                   # Development tools
│   ├── generate_grpc.sh    # gRPC code generation script
│   └── watch_grpc.sh       # Watch script for proto changes
└── pubspec.yaml           # Dependencies and configuration
```

## Dependencies

- **grpc**: ^5.1.0 - gRPC Dart package for client functionality
- **protobuf**: ^6.0.0 - Protocol Buffers support
- **provider**: ^6.1.5+1 - Dependency injection and state management
- **flutter**: SDK - Flutter framework

## gRPCBin Service Endpoints

The application connects to gRPCBin service which provides the following endpoints:

- **Index**: Service information and available endpoints
- **Empty**: Unary endpoint with no arguments
- **DummyUnary**: Unary endpoint that echoes received messages
- **DummyServerStream**: Server streaming (10 responses)
- **DummyClientStream**: Client streaming
- **DummyBidirectionalStreamStream**: Bidirectional streaming
- **SpecificError**: Test specific gRPC error codes
- **RandomError**: Test random gRPC errors
- **HeadersUnary**: Returns request headers
- **NoResponseUnary**: Unary endpoint with no response

## Getting Started

### Prerequisites

- Flutter SDK (>= 3.10.4)
- Dart SDK
- Protocol Buffers compiler (`protoc`)
- gRPC Dart plugin for protoc

### Installation

1. Clone the repository:
   ```bash
   git clone <repository-url>
   cd grpc_example
   ```

2. Install dependencies:
   ```bash
   flutter pub get
   ```

3. Generate gRPC code from proto files:
   ```bash
   chmod +x tool/generate_grpc.sh
   ./tool/generate_grpc.sh
   ```

### Running the Application

```bash
flutter run
```

### Code Generation

To regenerate gRPC code after modifying proto files:

```bash
./tool/generate_grpc.sh
```

For development with auto-watch:
```bash
./tool/watch_grpc.sh
```

## Usage

The application provides a simple UI to test gRPC operations:

1. Launch the app to see the gRPCBin Playground interface
2. Use the "Call gRPC" button to test unary calls
3. View response logs in the scrollable list
4. The app demonstrates the `DummyUnary` endpoint by default

## Architecture

### Service Layer

- **IGrpcService**: Abstract interface for gRPC operations
- **GrpcService**: Concrete implementation handling gRPC client connections
- **Generic Call Method**: Type-safe gRPC method invocation

### State Management

- Uses Provider pattern for dependency injection
- GrpcService is provided at the app root level
- Automatic resource cleanup on app disposal

### Code Generation

- Proto files in `protos/` directory
- Generated Dart code in `lib/generated/`
- Automated generation via shell scripts

## Development

### Adding New gRPC Methods

1. Update proto files in `protos/` directory
2. Run code generation: `./tool/generate_grpc.sh`
3. Implement new methods in `GrpcService`
4. Update UI to call new methods

### Proto File Structure

The project uses the `grpcbin.proto` service definition which includes:
- Complex message types with nested structures
- Various data types (strings, integers, enums, bytes, etc.)
- All gRPC call types (unary, streaming, bidirectional)
