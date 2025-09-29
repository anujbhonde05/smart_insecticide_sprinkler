# Learn Dart & Flutter: Complete Guide for Farmer App

This comprehensive guide will teach you the Dart and Flutter concepts used in building the Farmer App. Each section includes explanations, code examples, and practical exercises.

## Table of Contents
1. [Dart Basics](#dart-basics)
2. [Flutter Widgets](#flutter-widgets)
3. [Navigation](#navigation)
4. [State Management](#state-management)
5. [Multilingual Support](#multilingual-support)
6. [MQTT Client](#mqtt-client)
7. [Local Storage](#local-storage)
8. [Project Structure](#project-structure)

---

## Dart Basics

### Variables and Data Types

Dart is a statically typed language, but you can use `var`, `dynamic`, or explicit types.

```dart
// Explicit type declaration
String farmerName = "John";
int fieldSize = 100;
double temperature = 25.5;
bool isHealthy = true;

// Using var (type inferred)
var cropType = "Tomato"; // String
var plantCount = 500;    // int

// Lists (Arrays)
List<String> crops = ["Tomato", "Potato", "Wheat"];
List<int> temperatures = [20, 25, 30, 28];

// Maps (Dictionary/Object)
Map<String, dynamic> farmData = {
  'name': 'Green Valley Farm',
  'size': 100,
  'crops': ['Tomato', 'Potato'],
  'organic': true,
};
```

### Functions

Functions in Dart can have required and optional parameters.

```dart
// Basic function
void displayFarmInfo() {
  print("Welcome to Smart Farming!");
}

// Function with parameters
String getFarmGreeting(String farmerName, String farmName) {
  return "Hello $farmerName, welcome to $farmName!";
}

// Function with optional parameters
double calculateYield(double area, [double efficiency = 0.8]) {
  return area * efficiency * 100; // kg per hectare
}

// Named parameters (very common in Flutter)
Widget buildFarmCard({
  required String title,
  required IconData icon,
  Color? color,
  VoidCallback? onTap,
}) {
  return Card(
    color: color ?? Colors.white,
    child: ListTile(
      leading: Icon(icon),
      title: Text(title),
      onTap: onTap,
    ),
  );
}
```

### Classes and Objects

Dart is an object-oriented language. Here's how classes work:

```dart
// Basic class
class Farm {
  // Properties
  String name;
  double area;
  List<String> crops;
  
  // Constructor
  Farm(this.name, this.area, this.crops);
  
  // Named constructor
  Farm.smallFarm(String name) : 
    name = name, 
    area = 10.0, 
    crops = ['Tomato'];
  
  // Methods
  void addCrop(String crop) {
    crops.add(crop);
  }
  
  double getTotalValue() {
    return area * crops.length * 1000; // Simple calculation
  }
  
  // Getter
  String get summary => "$name: ${area}ha with ${crops.length} crops";
}

// Usage
Farm myFarm = Farm("Green Valley", 50.0, ["Wheat", "Corn"]);
myFarm.addCrop("Tomato");
print(myFarm.summary);
```

### Async Programming

Dart uses `Future` and `async/await` for asynchronous operations:

```dart
// Future represents a value that will be available in the future
Future<String> fetchWeatherData() async {
  // Simulate API call
  await Future.delayed(Duration(seconds: 2));
  return "Sunny, 25°C";
}

// Using async/await
Future<void> displayWeather() async {
  try {
    String weather = await fetchWeatherData();
    print("Weather: $weather");
  } catch (error) {
    print("Error fetching weather: $error");
  }
}

// Stream for continuous data (like sensor readings)
Stream<int> temperatureStream() async* {
  for (int i = 20; i <= 30; i++) {
    await Future.delayed(Duration(seconds: 1));
    yield i; // Emit temperature value
  }
}
```

---

## Flutter Widgets

Flutter apps are built using widgets. Everything is a widget!

### Basic Widgets

```dart
import 'package:flutter/material.dart';

class FarmDashboard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // App bar at the top
      appBar: AppBar(
        title: Text('Farm Dashboard'),
        backgroundColor: Colors.green,
        actions: [
          IconButton(
            icon: Icon(Icons.settings),
            onPressed: () {
              // Navigate to settings
            },
          ),
        ],
      ),
      
      // Main content
      body: Column(
        children: [
          // Container with padding and decoration
          Container(
            padding: EdgeInsets.all(16),
            margin: EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.green[100],
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              'Welcome to Smart Farming!',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          
          // Row for horizontal layout
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              // Card widget
              Card(
                elevation: 4,
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Icon(Icons.thermostat, size: 48, color: Colors.red),
                      SizedBox(height: 8),
                      Text('Temperature'),
                      Text('25°C', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
              ),
              
              Card(
                elevation: 4,
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Icon(Icons.water_drop, size: 48, color: Colors.blue),
                      SizedBox(height: 8),
                      Text('Humidity'),
                      Text('65%', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
              ),
            ],
          ),
          
          // Expanded widget takes remaining space
          Expanded(
            child: ListView.builder(
              itemCount: 5,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: Icon(Icons.eco),
                  title: Text('Crop Field ${index + 1}'),
                  subtitle: Text('Healthy condition'),
                  trailing: Icon(Icons.arrow_forward_ios),
                  onTap: () {
                    // Handle tap
                  },
                );
              },
            ),
          ),
        ],
      ),
      
      // Floating action button
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Add new crop or scan disease
        },
        child: Icon(Icons.camera_alt),
        backgroundColor: Colors.green,
      ),
    );
  }
}
```

### GridView for Dashboard Cards

```dart
class DashboardGrid extends StatelessWidget {
  final List<DashboardItem> items = [
    DashboardItem('Disease Detection', Icons.camera_alt, Colors.green),
    DashboardItem('Spray Control', Icons.water_drop, Colors.blue),
    DashboardItem('Heat Map', Icons.map, Colors.orange),
    DashboardItem('Reports', Icons.analytics, Colors.purple),
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: EdgeInsets.all(16),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2, // 2 columns
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
      ),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        return Card(
          elevation: 8,
          child: InkWell(
            onTap: () {
              // Navigate to feature
              Navigator.pushNamed(context, '/${item.title.toLowerCase()}');
            },
            borderRadius: BorderRadius.circular(12),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(item.icon, size: 64, color: item.color),
                SizedBox(height: 16),
                Text(
                  item.title,
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class DashboardItem {
  final String title;
  final IconData icon;
  final Color color;
  
  DashboardItem(this.title, this.icon, this.color);
}
```

---

## Navigation

Flutter provides powerful navigation capabilities.

### Basic Navigation

```dart
// Navigate to a new screen
Navigator.push(
  context,
  MaterialPageRoute(builder: (context) => DiseaseDetectionScreen()),
);

// Navigate and replace current screen
Navigator.pushReplacement(
  context,
  MaterialPageRoute(builder: (context) => LoginScreen()),
);

// Go back
Navigator.pop(context);

// Go back with data
Navigator.pop(context, 'Disease detected: Fungal infection');
```

### Named Routes

In your main app:

```dart
class FarmerApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Farmer App',
      initialRoute: '/',
      routes: {
        '/': (context) => SplashScreen(),
        '/login': (context) => LoginScreen(),
        '/dashboard': (context) => DashboardScreen(),
        '/disease-detection': (context) => DiseaseDetectionScreen(),
        '/spray-control': (context) => SprayControlScreen(),
      },
    );
  }
}

// Navigate using named routes
Navigator.pushNamed(context, '/disease-detection');
Navigator.pushReplacementNamed(context, '/dashboard');
```

### Bottom Navigation Bar

```dart
class MainScreen extends StatefulWidget {
  @override
  _MainScreenState createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;
  
  final List<Widget> _screens = [
    DashboardScreen(),
    HistoryScreen(),
    ReportsScreen(),
    SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard),
            label: 'Dashboard',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.history),
            label: 'History',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.analytics),
            label: 'Reports',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}
```

---

## State Management

Flutter apps need to manage state (data that can change).

### StatefulWidget with setState

```dart
class TemperatureMonitor extends StatefulWidget {
  @override
  _TemperatureMonitorState createState() => _TemperatureMonitorState();
}

class _TemperatureMonitorState extends State<TemperatureMonitor> {
  double _temperature = 25.0;
  bool _isLoading = false;

  Future<void> _updateTemperature() async {
    setState(() {
      _isLoading = true;
    });

    // Simulate API call
    await Future.delayed(Duration(seconds: 2));
    
    setState(() {
      _temperature = 20.0 + (30.0 * DateTime.now().millisecond / 1000);
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Temperature Monitor')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (_isLoading)
              CircularProgressIndicator()
            else
              Text(
                '${_temperature.toStringAsFixed(1)}°C',
                style: TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
              ),
            SizedBox(height: 32),
            ElevatedButton(
              onPressed: _updateTemperature,
              child: Text('Update Temperature'),
            ),
          ],
        ),
      ),
    );
  }
}
```

### Provider Pattern (Recommended)

First, create a data model:

```dart
import 'package:flutter/foundation.dart';

class FarmData extends ChangeNotifier {
  double _temperature = 25.0;
  double _humidity = 65.0;
  bool _isSprayingActive = false;
  List<String> _alerts = [];

  // Getters
  double get temperature => _temperature;
  double get humidity => _humidity;
  bool get isSprayingActive => _isSprayingActive;
  List<String> get alerts => _alerts;

  // Methods to update data
  void updateTemperature(double newTemp) {
    _temperature = newTemp;
    notifyListeners(); // Tells widgets to rebuild
  }

  void toggleSpraying() {
    _isSprayingActive = !_isSprayingActive;
    notifyListeners();
  }

  void addAlert(String alert) {
    _alerts.add(alert);
    notifyListeners();
  }

  void clearAlerts() {
    _alerts.clear();
    notifyListeners();
  }
}
```

Set up Provider in main app:

```dart
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => FarmData(),
      child: FarmerApp(),
    ),
  );
}
```

Use Provider in widgets:

```dart
class FarmDashboard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Farm Dashboard')),
      body: Consumer<FarmData>(
        builder: (context, farmData, child) {
          return Column(
            children: [
              Card(
                child: ListTile(
                  leading: Icon(Icons.thermostat),
                  title: Text('Temperature'),
                  subtitle: Text('${farmData.temperature}°C'),
                ),
              ),
              Card(
                child: ListTile(
                  leading: Icon(Icons.water_drop),
                  title: Text('Spray Status'),
                  subtitle: Text(
                    farmData.isSprayingActive ? 'Active' : 'Inactive'
                  ),
                  trailing: Switch(
                    value: farmData.isSprayingActive,
                    onChanged: (value) {
                      farmData.toggleSpraying();
                    },
                  ),
                ),
              ),
              if (farmData.alerts.isNotEmpty)
                Expanded(
                  child: ListView.builder(
                    itemCount: farmData.alerts.length,
                    itemBuilder: (context, index) {
                      return ListTile(
                        leading: Icon(Icons.warning, color: Colors.orange),
                        title: Text(farmData.alerts[index]),
                      );
                    },
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
```

---

## Multilingual Support

Using `easy_localization` package for multiple languages.

### Setup

1. Add to pubspec.yaml:
```yaml
dependencies:
  easy_localization: ^3.0.7

flutter:
  assets:
    - assets/translations/
```

2. Create translation files:

**assets/translations/en.json**
```json
{
  "welcome": "Welcome",
  "temperature": "Temperature",
  "start_spray": "Start Spray",
  "disease_detected": "Disease Detected"
}
```

**assets/translations/hi.json**
```json
{
  "welcome": "स्वागत",
  "temperature": "तापमान",
  "start_spray": "स्प्रे शुरू करें",
  "disease_detected": "रोग पाया गया"
}
```

3. Initialize in main.dart:
```dart
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();

  runApp(
    EasyLocalization(
      supportedLocales: [
        Locale('en', 'US'),
        Locale('hi', 'IN'),
        Locale('mr', 'IN'),
      ],
      path: 'assets/translations',
      fallbackLocale: Locale('en', 'US'),
      child: FarmerApp(),
    ),
  );
}

class FarmerApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,
      // ... rest of app
    );
  }
}
```

4. Use in widgets:
```dart
class WelcomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('welcome'.tr()), // Translates to current language
        actions: [
          IconButton(
            icon: Icon(Icons.language),
            onPressed: () => _showLanguageSelector(context),
          ),
        ],
      ),
      body: Column(
        children: [
          Text('temperature'.tr()),
          ElevatedButton(
            onPressed: () {},
            child: Text('start_spray'.tr()),
          ),
        ],
      ),
    );
  }

  void _showLanguageSelector(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Select Language'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: Text('English'),
              onTap: () {
                context.setLocale(Locale('en', 'US'));
                Navigator.pop(context);
              },
            ),
            ListTile(
              title: Text('हिंदी'),
              onTap: () {
                context.setLocale(Locale('hi', 'IN'));
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}
```

---

## MQTT Client

MQTT is used for IoT communication with ESP32/ESP8266 devices.

### Basic MQTT Service

```dart
import 'package:mqtt_client/mqtt_client.dart';
import 'package:mqtt_client/mqtt_server_client.dart';
import 'package:flutter/foundation.dart';

class MqttService extends ChangeNotifier {
  MqttServerClient? _client;
  bool _isConnected = false;
  String _sprayStatus = 'stopped';

  bool get isConnected => _isConnected;
  String get sprayStatus => _sprayStatus;

  Future<void> connect() async {
    _client = MqttServerClient('your-mqtt-broker.com', 'farmer_app_client');
    _client!.port = 1883;
    _client!.keepAlivePeriod = 30;
    _client!.autoReconnect = true;

    final connMessage = MqttConnectMessage()
        .withClientIdentifier('farmer_app_client')
        .startClean()
        .withWillQos(MqttQos.atMostOnce);
    _client!.connectionMessage = connMessage;

    try {
      await _client!.connect();
      
      if (_client!.connectionStatus!.state == MqttConnectionState.connected) {
        _isConnected = true;
        
        // Subscribe to status updates from ESP32
        _client!.subscribe('farm/esp32/spray/status', MqttQos.atMostOnce);
        
        // Listen for messages
        _client!.updates!.listen(_handleMessage);
        
        notifyListeners();
      }
    } catch (e) {
      print('MQTT connection failed: $e');
    }
  }

  void _handleMessage(List<MqttReceivedMessage<MqttMessage>> messages) {
    for (var message in messages) {
      final topic = message.topic;
      final payload = MqttPublishPayload.bytesToStringAsString(
        (message.payload as MqttPublishMessage).payload.message,
      );

      if (topic == 'farm/esp32/spray/status') {
        _sprayStatus = payload;
        notifyListeners();
      }
    }
  }

  void sendSprayCommand(String command) {
    if (_client != null && _isConnected) {
      final builder = MqttClientPayloadBuilder();
      builder.addString(command);
      _client!.publishMessage(
        'farm/esp32/spray/control',
        MqttQos.atMostOnce,
        builder.payload!,
      );
    }
  }

  void startSpray() {
    sendSprayCommand('START');
  }

  void stopSpray() {
    sendSprayCommand('STOP');
  }

  void disconnect() {
    _client?.disconnect();
    _isConnected = false;
    notifyListeners();
  }
}
```

### Using MQTT Service

```dart
class SprayControlScreen extends StatefulWidget {
  @override
  _SprayControlScreenState createState() => _SprayControlScreenState();
}

class _SprayControlScreenState extends State<SprayControlScreen> {
  @override
  void initState() {
    super.initState();
    // Connect to MQTT when screen loads
    Provider.of<MqttService>(context, listen: false).connect();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Spray Control')),
      body: Consumer<MqttService>(
        builder: (context, mqttService, child) {
          return Column(
            children: [
              // Connection Status
              Card(
                color: mqttService.isConnected ? Colors.green[100] : Colors.red[100],
                child: ListTile(
                  leading: Icon(
                    mqttService.isConnected ? Icons.wifi : Icons.wifi_off,
                    color: mqttService.isConnected ? Colors.green : Colors.red,
                  ),
                  title: Text('MQTT Connection'),
                  subtitle: Text(
                    mqttService.isConnected ? 'Connected' : 'Disconnected'
                  ),
                ),
              ),

              // Spray Status
              Card(
                child: ListTile(
                  leading: Icon(Icons.water_drop),
                  title: Text('Spray Status'),
                  subtitle: Text(mqttService.sprayStatus.toUpperCase()),
                ),
              ),

              // Control Buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(
                    onPressed: mqttService.isConnected ? mqttService.startSpray : null,
                    child: Text('START'),
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                  ),
                  ElevatedButton(
                    onPressed: mqttService.isConnected ? mqttService.stopSpray : null,
                    child: Text('STOP'),
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }
}
```

---

## Local Storage

### Using Hive (NoSQL Database)

```dart
import 'package:hive_flutter/hive_flutter.dart';

// Data model
@HiveType(typeId: 0)
class FarmRecord extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  DateTime date;

  @HiveField(2)
  String fieldName;

  @HiveField(3)
  String diseaseType;

  @HiveField(4)
  bool treated;

  FarmRecord({
    required this.id,
    required this.date,
    required this.fieldName,
    required this.diseaseType,
    required this.treated,
  });
}

// Service for managing farm records
class FarmDataService {
  static const String _boxName = 'farm_records';
  late Box<FarmRecord> _box;

  Future<void> init() async {
    await Hive.initFlutter();
    Hive.registerAdapter(FarmRecordAdapter());
    _box = await Hive.openBox<FarmRecord>(_boxName);
  }

  Future<void> addRecord(FarmRecord record) async {
    await _box.put(record.id, record);
  }

  List<FarmRecord> getAllRecords() {
    return _box.values.toList();
  }

  List<FarmRecord> getRecordsByDate(DateTime date) {
    return _box.values.where((record) {
      return record.date.year == date.year &&
             record.date.month == date.month &&
             record.date.day == date.day;
    }).toList();
  }

  Future<void> updateRecord(String id, FarmRecord newRecord) async {
    await _box.put(id, newRecord);
  }

  Future<void> deleteRecord(String id) async {
    await _box.delete(id);
  }

  void close() {
    _box.close();
  }
}
```

### Using SharedPreferences (Simple Key-Value Storage)

```dart
import 'package:shared_preferences/shared_preferences.dart';

class PreferencesService {
  static SharedPreferences? _prefs;

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // Save user preferences
  static Future<void> setUserName(String name) async {
    await _prefs?.setString('user_name', name);
  }

  static String? getUserName() {
    return _prefs?.getString('user_name');
  }

  static Future<void> setSprayThreshold(double threshold) async {
    await _prefs?.setDouble('spray_threshold', threshold);
  }

  static double getSprayThreshold() {
    return _prefs?.getDouble('spray_threshold') ?? 60.0;
  }

  static Future<void> setNotificationsEnabled(bool enabled) async {
    await _prefs?.setBool('notifications_enabled', enabled);
  }

  static bool getNotificationsEnabled() {
    return _prefs?.getBool('notifications_enabled') ?? true;
  }

  // Save list of favorite fields
  static Future<void> setFavoriteFields(List<String> fields) async {
    await _prefs?.setStringList('favorite_fields', fields);
  }

  static List<String> getFavoriteFields() {
    return _prefs?.getStringList('favorite_fields') ?? [];
  }
}
```

---

## Project Structure

### Recommended Flutter Project Structure

```
lib/
├── main.dart                 # App entry point
├── models/                   # Data models
│   ├── farm_record.dart
│   ├── user.dart
│   └── infection_data.dart
├── screens/                  # UI screens
│   ├── splash_screen.dart
│   ├── login_screen.dart
│   ├── dashboard_screen.dart
│   ├── disease_detection_screen.dart
│   ├── spray_control_screen.dart
│   ├── heatmap_screen.dart
│   ├── history_screen.dart
│   ├── reports_screen.dart
│   └── settings_screen.dart
├── services/                 # Business logic and external services
│   ├── auth_service.dart
│   ├── mqtt_service.dart
│   ├── farm_data_service.dart
│   └── preferences_service.dart
├── utils/                    # Helper functions and constants
│   ├── app_theme.dart
│   ├── constants.dart
│   └── helpers.dart
└── widgets/                  # Reusable UI components
    ├── custom_button.dart
    ├── farm_card.dart
    └── loading_spinner.dart

assets/
├── translations/             # Language files
│   ├── en.json
│   ├── hi.json
│   └── mr.json
└── images/                   # App images
    ├── logo.png
    └── icons/
```

### Example Reusable Widget

```dart
// widgets/farm_card.dart
class FarmCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final VoidCallback? onTap;

  const FarmCard({
    Key? key,
    required this.title,
    required this.subtitle,
    required this.icon,
    this.color = Colors.green,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: color, size: 24),
              ),
              SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
              Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
            ],
          ),
        ),
      ),
    );
  }
}

// Usage in a screen
class DashboardScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Farm Dashboard')),
      body: ListView(
        children: [
          FarmCard(
            title: 'Temperature',
            subtitle: '25°C - Normal',
            icon: Icons.thermostat,
            color: Colors.red,
            onTap: () => Navigator.pushNamed(context, '/temperature'),
          ),
          FarmCard(
            title: 'Humidity',
            subtitle: '65% - Optimal',
            icon: Icons.water_drop,
            color: Colors.blue,
            onTap: () => Navigator.pushNamed(context, '/humidity'),
          ),
          FarmCard(
            title: 'Spray System',
            subtitle: 'Ready to use',
            icon: Icons.agriculture,
            color: Colors.green,
            onTap: () => Navigator.pushNamed(context, '/spray-control'),
          ),
        ],
      ),
    );
  }
}
```

## Key Concepts Summary

1. **Dart Basics**: Variables, functions, classes, async programming
2. **Flutter Widgets**: Building UI with widgets like Scaffold, Container, Card, etc.
3. **Navigation**: Moving between screens using Navigator
4. **State Management**: Managing app data with setState and Provider
5. **Multilingual Support**: Supporting multiple languages with easy_localization
6. **MQTT Client**: Communicating with IoT devices
7. **Local Storage**: Storing data locally with Hive and SharedPreferences
8. **Project Structure**: Organizing code in a scalable way

This guide covers all the major concepts used in the Farmer App. Practice by building small examples and gradually combining these concepts to create more complex features!