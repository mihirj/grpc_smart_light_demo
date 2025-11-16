# gRPC Smart Light Demo - Dart & Flutter

A complete monorepo demonstrating gRPC communication between a Dart server and Flutter client, simulating a smart RGB light bulb controller.

📝 **[Read the full tutorial on my blog](https://mihirjoshi.hashnode.dev/create-a-grpc-client-server-app-from-scratch-with-dart-and-flutter)**

## Projects

- **`protos/`** - Shared Protocol Buffer definitions and generated Dart code
- **`server/`** - Dart gRPC server implementation
- **`flutter_client/`** - Flutter mobile/desktop client application

## Quick Start

### 1. Setup Protocol Buffers

```bash
cd protos
dart pub get
```

### 2. Start the Server

```bash
cd ../server
dart pub get
dart run ./bin/server.dart
```

### 3. Run the Flutter Client

```bash
cd ../flutter_client
flutter pub get
flutter run
```

## Prerequisites

- [Dart SDK](https://dart.dev/get-dart) ^3.9.2
- [Flutter SDK](https://flutter.dev/docs/get-started/install) ^3.35
- [Protocol Buffer Compiler](https://google.github.io/proto-lens/installing-protoc.html)

## Features

- Unary gRPC calls (GetLightStatus, SetLightStatus)
- Real-time light control (on/off, brightness, RGB colors)
- Cross-platform Flutter client
- Type-safe Protocol Buffers

## Documentation

Each project has its own README with detailed instructions:

- [protos/README.md](protos/README.md)
- [server/README.md](server/README.md)
- [flutter_client/README.md](flutter_client/README.md)

## Architecture

```
┌─────────────────┐         gRPC          ┌─────────────────┐
│  Flutter Client │ ◄──────────────────►  │   Dart Server   │
│                 │    Protocol Buffers   │  (Port 50051)   │
└─────────────────┘                       └─────────────────┘
                              │
                              ▼
                    ┌─────────────────┐
                    │  Protos Package │
                    │  (Shared Types) │
                    └─────────────────┘
```

## License

The MIT License (MIT)

Copyright © 2025 <copyright holders>

Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files (the “Software”), to deal in the Software without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED “AS IS”, WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.
