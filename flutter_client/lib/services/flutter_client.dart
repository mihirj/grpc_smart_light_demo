import 'dart:async';

import 'package:flutter/material.dart';
import 'package:grpc/grpc.dart';
import 'package:protos/protos.dart';

class GrpcClient {
  late ClientChannel _channel;
  late SmartLightClient _stub;

  // NOTE: 'localhost' works for desktop/web.
  // For Android Emulator, use '10.0.2.2'.
  // For iOS Simulator, use 'localhost' or '127.0.0.1'.
  final String _host = 'localhost';
  final int _port = 50051;

  String get host => _host;

  GrpcClient() {
    _channel = ClientChannel(
      _host,    
      port: _port,
      options: const ChannelOptions(credentials: ChannelCredentials.insecure()),
    );
    _stub = SmartLightClient(_channel);
  }

  Future<LightState> getLightStatus() async {
    try {
      return await _stub.getLightStatus(GetLightStatusRequest());
    } catch (e) {
      debugPrint('Error getting light status: $e');
      rethrow;
    }
  }

  Future<LightState> setLightStatus(LightState state) async {
    try {
      final request = LightRequest(state: state);
      return await _stub.setLightStatus(request);
    } catch (e) {
      debugPrint('Error setting light status: $e');
      rethrow;
    }
  }

  void dispose() {
    _channel.shutdown();
  }
}
