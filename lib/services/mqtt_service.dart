import 'package:flutter/foundation.dart';
import 'package:mqtt_client/mqtt_client.dart';
import 'package:mqtt_client/mqtt_server_client.dart';

enum SprayMode { manual, auto }
enum SprayStatus { stopped, spraying, paused }

class MqttService extends ChangeNotifier {
  MqttServerClient? _client;
  bool _isConnected = false;
  SprayMode _currentMode = SprayMode.manual;
  SprayStatus _currentStatus = SprayStatus.stopped;
  String _connectionStatus = 'Disconnected';
  
  // Mock ESP32 settings
  static const String _brokerAddress = 'test.mosquitto.org'; // Public MQTT broker for testing
  static const int _brokerPort = 1883;
  static const String _clientId = 'farmer_app_client';
  static const String _sprayTopic = 'farmer/esp32/spray/control';
  static const String _statusTopic = 'farmer/esp32/spray/status';

  // Getters
  bool get isConnected => _isConnected;
  SprayMode get currentMode => _currentMode;
  SprayStatus get currentStatus => _currentStatus;
  String get connectionStatus => _connectionStatus;

  Future<void> initializeMqtt() async {
    try {
      _connectionStatus = 'Connecting...';
      notifyListeners();

      _client = MqttServerClient(_brokerAddress, _clientId);
      _client!.port = _brokerPort;
      _client!.keepAlivePeriod = 30;
      _client!.autoReconnect = true;
      _client!.logging(on: true);
      
      // Set connection message
      final connMessage = MqttConnectMessage()
          .withClientIdentifier(_clientId)
          .startClean()
          .withWillQos(MqttQos.atMostOnce);
      _client!.connectionMessage = connMessage;

      // Connect
      await _client!.connect();
      
      if (_client!.connectionStatus!.state == MqttConnectionState.connected) {
        _isConnected = true;
        _connectionStatus = 'Connected';
        
        // Subscribe to status updates
        _client!.subscribe(_statusTopic, MqttQos.atMostOnce);
        
        // Listen for messages
        _client!.updates!.listen(_handleMessage);
        
        // Simulate initial status
        _simulateEsp32Connection();
      } else {
        _connectionStatus = 'Connection Failed';
      }
    } catch (e) {
      _connectionStatus = 'Error: ${e.toString()}';
      _isConnected = false;
    }
    
    notifyListeners();
  }

  void _handleMessage(List<MqttReceivedMessage<MqttMessage>> messages) {
    for (var message in messages) {
      final topic = message.topic;
      final payload = MqttPublishPayload.bytesToStringAsString(
        (message.payload as MqttPublishMessage).payload.message,
      );
      
      if (topic == _statusTopic) {
        _handleStatusUpdate(payload);
      }
    }
  }

  void _handleStatusUpdate(String payload) {
    // Parse ESP32 status response
    if (payload.contains('spraying')) {
      _currentStatus = SprayStatus.spraying;
    } else if (payload.contains('stopped')) {
      _currentStatus = SprayStatus.stopped;
    } else if (payload.contains('paused')) {
      _currentStatus = SprayStatus.paused;
    }
    
    notifyListeners();
  }

  Future<void> setSprayMode(SprayMode mode) async {
    _currentMode = mode;
    
    if (_isConnected) {
      final command = mode == SprayMode.manual ? 'MODE:MANUAL' : 'MODE:AUTO';
      await _sendCommand(command);
    }
    
    notifyListeners();
  }

  Future<void> startSpray() async {
    if (_isConnected) {
      await _sendCommand('SPRAY:START');
      _currentStatus = SprayStatus.spraying;
    } else {
      // Simulate for demo
      _currentStatus = SprayStatus.spraying;
    }
    
    notifyListeners();
  }

  Future<void> stopSpray() async {
    if (_isConnected) {
      await _sendCommand('SPRAY:STOP');
      _currentStatus = SprayStatus.stopped;
    } else {
      // Simulate for demo
      _currentStatus = SprayStatus.stopped;
    }
    
    notifyListeners();
  }

  Future<void> pauseSpray() async {
    if (_isConnected) {
      await _sendCommand('SPRAY:PAUSE');
      _currentStatus = SprayStatus.paused;
    } else {
      // Simulate for demo
      _currentStatus = SprayStatus.paused;
    }
    
    notifyListeners();
  }

  Future<void> _sendCommand(String command) async {
    if (_client != null && _isConnected) {
      final builder = MqttClientPayloadBuilder();
      builder.addString(command);
      _client!.publishMessage(_sprayTopic, MqttQos.atMostOnce, builder.payload!);
    }
  }

  void _simulateEsp32Connection() {
    // Simulate ESP32 responses for demo purposes
    Future.delayed(const Duration(seconds: 2), () {
      if (_isConnected) {
        _handleStatusUpdate('status:stopped');
      }
    });
  }

  Future<void> disconnect() async {
    if (_client != null) {
      _client!.disconnect();
    }
    _isConnected = false;
    _connectionStatus = 'Disconnected';
    notifyListeners();
  }

  @override
  void dispose() {
    disconnect();
    super.dispose();
  }
}