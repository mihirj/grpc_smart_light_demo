# gRPC Flutter Client - Smart RGB Bulb Demo

A Flutter application demonstrating gRPC and Protocol Buffers integration by simulating a smart RGB bulb controller. This client communicates with a gRPC server to control light state including power, brightness, and RGB color values.

## Features

- **Real-time Control**: Adjust bulb state (on/off, brightness, RGB color) via gRPC
- **Unary RPCs**: `GetLightStatus` and `SetLightStatus` methods
- **Cross-platform**: Works on Android, iOS, Desktop, and Web
- **Visual Feedback**: Interactive UI with live bulb visualization

## Architecture

```
┌─────────────────┐         gRPC          ┌─────────────────┐
│  Flutter Client │ ◄──────────────────► │   gRPC Server   │
│  (This Project) │    Protocol Buffers   │  (Port 50051)   │
└─────────────────┘                        └─────────────────┘
```

## Prerequisites

- Flutter SDK 3.35 or higher
- Dart SDK
- Running gRPC server on port `50051`
- Proto definitions from `../protos` package

## Installation

1. Clone the repository and navigate to the project:

   ```bash
   cd flutter_client
   ```

2. Install dependencies:

   ```bash
   flutter pub get
   ```

3. Ensure the gRPC server is running on the appropriate host

## Configuration

### Host Connection Settings

The client connects to the gRPC server via settings in `lib/service/grpc_client.dart`. **You must configure the correct host based on your platform:**

| Platform                          | Host Value                                  | Reason                                    |
| --------------------------------- | ------------------------------------------- | ----------------------------------------- |
| **Android Emulator**              | `10.0.2.2`                                  | Special alias to host machine's localhost |
| **iOS Simulator**                 | `localhost` or `127.0.0.1`                  | Direct localhost access                   |
| **Desktop (macOS/Linux/Windows)** | `localhost`                                 | Direct localhost access                   |
| **Web**                           | `localhost`                                 | Direct localhost access                   |
| **Physical Device**               | Your machine's IP (e.g., `'192.xxx.x.xxx'`) | Use network IP address                    |

### Updating the Host

Edit `lib/service/grpc_client.dart`:

```dart
class GrpcClient {
  // Change this value based on your platform:
  final String _host = 'localhost';  // Update this!
  final int _port = 50051;

  // ...
}
```

**Examples:**

For Android Emulator:

```dart
final String _host = '10.0.2.2';
```

For iOS Simulator:

```dart
final String _host = 'localhost';
```

For Physical Device (replace with your machine's IP):

```dart
final String _host = '192.xxx.x.xxx';
```

## Running the Application

### 1. Start the gRPC Server

Before running the client, ensure your gRPC server is running on port `50051`. The server should implement the `SmartLight` service defined in your proto files.

### 2. Run the Flutter Client

```bash
flutter run
```

## Usage

Once the app is running:

1. **Power Toggle**: Switch the bulb on/off
2. **Brightness Control**: Adjust brightness from 10-100%
3. **Color Selection**: Modify RGB values (0-255) using individual sliders
4. **Refresh**: Reset to default state (white at 100% brightness)

The app automatically fetches the current light state on startup and updates the server with each UI interaction.

## Project Structure

```
lib/
├── main.dart                    # App entry point
├── smart_rgb_bulb_page.dart     # Main UI and state management
└── service/
    └── grpc_client.dart         # gRPC client implementation
```

## Troubleshooting

### Connection Refused / Connection Error

**Problem**: "Connection Error: SocketException" or similar

**Solutions**:

- ✅ Verify the gRPC server is running
- ✅ Check the host value matches your platform (see Configuration section)
- ✅ For Android Emulator, use `10.0.2.2`, not `localhost`
- ✅ For physical devices, ensure both devices are on the same network
- ✅ Check firewall settings allow port `50051`
- ✅ Verify the server is listening on `0.0.0.0`, not just `127.0.0.1`

### Proto Package Not Found

**Problem**: "Package 'protos' not found"

**Solution**: Ensure the `../protos` directory exists with generated Dart code from your `.proto` files

## Dependencies

- `grpc: ^4.3.1` - Dart gRPC implementation
- `protos` - Local package with generated Protocol Buffer code (Check Blog Post, link given below)

## Learn More

- [gRPC Documentation](https://grpc.io/docs/)
- [Protocol Buffers](https://protobuf.dev/)
- [Flutter gRPC Guide](https://pub.dev/packages/grpc)
- [Blog Post of this demo](https://mihirjoshi.hashnode.dev/create-a-grpc-client-server-app-from-scratch-with-dart-and-flutter)
