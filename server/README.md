# gRPC Smart Light Server

A Dart server application demonstrating gRPC and Protocol Buffers for controlling a smart light system. This server handles requests from clients to get and set light state (on/off, brightness, and RGB color values).

**Blog Post:** [Create a gRPC Client-Server App from Scratch with Dart and Flutter](https://mihirjoshi.hashnode.dev/create-a-grpc-client-server-app-from-scratch-with-dart-and-flutter)

## Overview

This project showcases:

- **gRPC** server implementation in Dart
- **Protocol Buffers** for efficient data serialization
- Bidirectional communication between server and clients
- State management for a smart light device

## Prerequisites

- [Dart SDK](https://dart.dev/get-dart)
- Protocol Buffer compiler ([protoc](https://google.github.io/proto-lens/installing-protoc.html))
- `protos` package (shared protobuf definitions)

## Installation

1. Clone the repository
2. Install dependencies:
   ```bash
   dart pub get
   ```

## Running the Server

Start the gRPC server on port 50051:

```bash
dart run bin/server.dart
```

You should see:

```
💡 Server listening on port 50051...
```

The server is now ready to accept gRPC requests from clients.

## Server Features

### Available RPC Methods

1. **GetLightStatus** - Retrieves current light state

   - Returns: `LightState` (isOn, brightness, colorR, colorG, colorB)

2. **SetLightStatus** - Updates the light state
   - Accepts: `LightRequest` with new `LightState`
   - Returns: Updated `LightState`

### Default Light State

The server initializes with:

- Power: ON
- Brightness: 100%
- Color: White (RGB: 255, 255, 255)

## Development

The server logs all incoming requests to the console for monitoring:

- Client requests for light status
- Client updates to light status

## Project Structure

```
bin/
  server.dart          # Main server implementation
pubspec.yaml          # Project dependencies
```

## Notes

- The server maintains an in-memory state (resets on restart)
- Port 50051 is the default gRPC port
- Ensure the `protos` package is properly configured with your `.proto` definitions
