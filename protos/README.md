# Protos

A Dart library containing generated gRPC and Protocol Buffer code for the SmartLight service. This package provides the necessary source files for both gRPC server and client implementations.

**Tutorial**: [Create a gRPC Client-Server App from Scratch with Dart and Flutter](https://mihirjoshi.hashnode.dev/create-a-grpc-client-server-app-from-scratch-with-dart-and-flutter)

## Overview

### What is Protocol Buffers?

Protocol Buffers (protobuf) is a language-neutral, platform-neutral serialization format developed by Google. It allows you to define structured data once and generate source code in multiple languages to read and write that data efficiently.

### What is gRPC?

gRPC is a high-performance, open-source RPC (Remote Procedure Call) framework that uses Protocol Buffers as its interface definition language. It enables efficient communication between services with support for streaming, authentication, and more.

## Project Structure

```
proto/
  light.proto          # Protocol Buffer definitions
lib/
  src/
    light.pb.dart      # Generated protobuf messages
    light.pbenum.dart  # Generated enums
    light.pbgrpc.dart  # Generated gRPC service stubs
    light.pbjson.dart  # Generated JSON serialization
```

## Prerequisites

Before generating code, you need to install:

1. **Protocol Buffer Compiler (protoc)**

   ```bash
   # macOS
   brew install protobuf

   # Verify installation
   protoc --version
   ```

2. **Dart protoc plugin**

   ```bash
   dart pub global activate protoc_plugin

   # Add to PATH if not already (add to ~/.zshrc)
   export PATH="$PATH":"$HOME/.pub-cache/bin"
   ```

## Generating Dart Code from .proto Files

### Step 1: Write or modify `.proto` file

Ensure that Protocol Buffer definitions file (`*.proto`) available in the `proto/` directory (e.g., `proto/light.proto`).

### Step 2: Run the protoc compiler

From the project root directory, run:

```bash
protoc --dart_out=grpc:lib/src -Iproto proto/light.proto
```

**Command breakdown:**

- `--dart_out=grpc:lib/src` - Generate Dart code with gRPC support in `lib/src/`
- `-Iproto` - Look for imports in the `proto/` directory
- `proto/light.proto` - The input `.proto` file

### Step 3: Install dependencies

```bash
dart pub get
```

### Step 4: Use the generated code

Import the generated files in your Dart code:

```dart
import 'package:protos/src/light.pbgrpc.dart';
```

## Generated Files

After compilation, you'll have:

- `*.pb.dart` - Message classes
- `*.pbenum.dart` - Enum definitions
- `*.pbgrpc.dart` - Service client and server stubs
- `*.pbjson.dart` - JSON conversion utilities

## Usage

The generated code can be used in both gRPC servers and clients:

**Server side**: Implement the service interface

**Client side**: Use the generated client stub to make RPC calls

For more information on using gRPC in Dart, see the [official gRPC Dart documentation](https://grpc.io/docs/languages/dart/).
