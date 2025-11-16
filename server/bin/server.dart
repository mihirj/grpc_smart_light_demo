import 'package:grpc/grpc.dart';
import 'package:protos/protos.dart';

class SmartLightDatabase {
  LightState _currentState = LightState(
    isOn: true,
    brightness: 100,
    colorR: 255,
    colorG: 255,
    colorB: 255,
  );

  LightState get currentState => _currentState;

  LightState updateState(LightState newState) {
    _currentState = newState;
    return _currentState;
  }
}

class SmartLightService extends SmartLightServiceBase {
  final SmartLightDatabase _db;

  SmartLightService(this._db);

  @override
  Future<LightState> getLightStatus(
    ServiceCall call,
    GetLightStatusRequest request,
  ) async {
    print('Client asked for light status.');
    return _db.currentState;
  }

  @override
  Future<LightState> setLightStatus(
    ServiceCall call,
    LightRequest request,
  ) async {
    print('Client is setting new light status:\n${request.state}');
    return _db.updateState(request.state);
  }
}

Future<void> main(List<String> args) async {
  final db = SmartLightDatabase();
  final service = SmartLightService(db);

  final server = Server.create(services: [service]);

  final port = 50051;
  await server.serve(port: port);

  print('💡 Server listening on port $port...');
}
