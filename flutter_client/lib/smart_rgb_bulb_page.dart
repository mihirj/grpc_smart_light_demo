import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_client/services/flutter_client.dart';
import 'package:protos/protos.dart';

class SmartRGBBulbPage extends StatefulWidget {
  const SmartRGBBulbPage({super.key});

  @override
  State<SmartRGBBulbPage> createState() => _SmartRGBBulbPageState();
}

class _SmartRGBBulbPageState extends State<SmartRGBBulbPage> {
  final GrpcClient _client = GrpcClient();
  LightState? _currentState;
  String _error = '';

  @override
  void initState() {
    super.initState();
    _fetchStatus();
  }

  @override
  void dispose() {
    _client.dispose();
    super.dispose();
  }

  Future<void> _fetchStatus() async {
    setState(() => _error = '');
    try {
      final status = await _client.getLightStatus();
      setState(() => _currentState = status);
    } catch (e) {
      setState(() => _error = 'Connection Error: ${e.toString()}');
    }
  }

  Future<void> _updateStatus({
    bool? isOn,
    int? brightness,
    int? colorR,
    int? colorG,
    int? colorB,
  }) async {
    final newState = LightState()
      ..isOn = isOn ?? _currentState!.isOn
      ..brightness = brightness ?? _currentState!.brightness
      ..colorR = colorR ?? _currentState!.colorR
      ..colorG = colorG ?? _currentState!.colorG
      ..colorB = colorB ?? _currentState!.colorB;
    setState(() {
      _error = '';
      _currentState = newState;
    });

    try {
      final status = await _client.setLightStatus(newState);
      setState(() => _currentState = status);
    } catch (e) {
      setState(() => _error = 'Connection Error: ${e.toString()}');
      _fetchStatus();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('gRPC Smart Light'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => _updateStatus(
              isOn: _currentState?.isOn,
              brightness: 100,
              colorR: 255,
              colorG: 255,
              colorB: 255,
            ),
          ),
        ],
      ),
      body: _currentState == null
          ? Center(
              child: _error.isNotEmpty
                  ? Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Text(
                        'Error: $_error\n\n'
                        'Is the server running?\n'
                        'Is the host IP (${_client.host}) correct for your emulator?',
                      ),
                    )
                  : const CircularProgressIndicator(),
            )
          : buildControls(),
    );
  }

  Widget buildControls() {
    final state = _currentState!;

    final bulbColor = Color.fromRGBO(
      state.colorR,
      state.colorG,
      state.colorB,
      state.brightness / 100,
    );

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Icon(
              Icons.lightbulb,
              color: state.isOn ? bulbColor : Colors.grey,
              size: 200,
            ),
          ),
          const SizedBox(height: 32),
          if (_error.isNotEmpty)
            Center(
              child: Text(_error, style: const TextStyle(color: Colors.red)),
            ),
          // On/Off Switch
          ListTile(
            title: const Text('Power'),
            trailing: Switch(
              value: state.isOn,
              onChanged: (value) {
                _updateStatus(isOn: value);
              },
            ),
          ),
          const Divider(),

          // Brightness Slider
          const Padding(
            padding: EdgeInsets.only(left: 16.0, top: 8.0),
            child: Text('Brightness'),
          ),
          Slider(
            value: state.brightness.toDouble(),
            min: 10,
            max: 100,
            divisions: 100,
            label: state.brightness.toString(),
            onChanged: (value) {
              _updateStatus(brightness: value.toInt());
            },
          ),
          const Divider(),

          // Color Sliders
          const Padding(
            padding: EdgeInsets.only(left: 16.0, top: 8.0),
            child: Text('Color (RGB)'),
          ),
          _buildColorSlider('Red', state.colorR, (r) {
            _updateStatus(colorR: r.toInt());
          }),
          _buildColorSlider('Green', state.colorG, (g) {
            _updateStatus(colorG: g.toInt());
          }),
          _buildColorSlider('Blue', state.colorB, (b) {
            _updateStatus(colorB: b.toInt());
          }),
        ],
      ),
    );
  }

  Widget _buildColorSlider(
    String label,
    int value,
    ValueChanged<double> onChanged,
  ) {
    return Row(
      children: [
        SizedBox(
          width: 50,
          child: Text(label, style: const TextStyle(fontSize: 12)),
        ),
        Expanded(
          child: Slider(
            value: value.toDouble(),
            min: 0,
            max: 255,
            divisions: 255,
            activeColor: label == 'Red'
                ? Colors.red
                : label == 'Green'
                ? Colors.green
                : Colors.blue,
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }
}
