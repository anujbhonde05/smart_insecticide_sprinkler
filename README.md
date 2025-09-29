# 🌾 Smart Farmer App - IoT Integrated Agriculture Solution

A comprehensive Flutter application designed for modern farmers to manage their crops efficiently using IoT technology. Features include disease detection, smart spray control, infection monitoring, and cost analysis.

## 📱 App Features

### Core Functionality
- **🔍 Live Camera Disease Detection** - AI-powered crop disease identification (placeholder for TensorFlow integration)
- **🚿 Smart Spray Control** - Manual/Auto spray system control via MQTT communication with ESP32/ESP8266
- **🗺️ Infection Levels Heatmap** - Visual representation of crop infection areas
- **📊 Infection History & Reports** - Track past infections and analyze cost savings
- **🌐 Multi-language Support** - English, Hindi, and Marathi

### User Experience
- **🎨 Clean, Farmer-Friendly UI** - Big icons, minimal text, outdoor-optimized design
- **📱 Responsive Design** - Works seamlessly on Android devices
- **🌞 High Contrast Theme** - Excellent visibility in outdoor conditions
- **🔄 Real-time Updates** - Live IoT data integration

## 🛠️ Technology Stack

- **Frontend**: Flutter (Dart)
- **State Management**: Provider
- **IoT Communication**: MQTT over WiFi
- **Local Storage**: Hive + SQLite
- **Internationalization**: easy_localization
- **Camera**: Camera plugin
- **Permissions**: Permission handler

## 📁 Project Structure

```
farmer_app/
├── lib/
│   ├── main.dart                 # App entry point
│   ├── screens/                  # All UI screens
│   │   ├── splash_screen.dart
│   │   ├── login_screen.dart
│   │   ├── dashboard_screen.dart
│   │   ├── disease_detection_screen.dart
│   │   ├── spray_control_screen.dart
│   │   ├── heatmap_screen.dart
│   │   ├── history_screen.dart
│   │   ├── reports_screen.dart
│   │   └── settings_screen.dart
│   ├── services/                 # Business logic
│   │   ├── auth_service.dart
│   │   └── mqtt_service.dart
│   └── utils/                    # Utilities
│       └── app_theme.dart
├── assets/
│   └── translations/             # Language files
│       ├── en.json
│       ├── hi.json
│       └── mr.json
├── UI_FLOW_WIREFRAMES.md        # Complete UI/UX documentation
└── learn-dart.md                # Comprehensive learning guide
```

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (>=3.9.2)
- Android Studio / VS Code
- Android device or emulator

### Installation

1. **Clone and Navigate**
   ```bash
   cd farmer_app
   ```

2. **Install Dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the Application**
   ```bash
   flutter run
   ```

### Demo Credentials
- **Username**: Any non-empty string
- **Password**: Minimum 4 characters

## 📱 App Flow

### Authentication & Setup
```
Splash Screen → Login → Language Selection → Dashboard
```

### Main Dashboard Features
```
Dashboard
├── 📷 Disease Detection
├── 🚿 Spray Control  
├── 🗺️ Infection Heatmap
├── 📋 Infection History
├── 📊 Cost Reports
└── ⚙️ Settings
```

## 🔧 IoT Integration

### MQTT Communication
- **Broker**: Configurable MQTT broker (test.mosquitto.org for demo)
- **Topics**: 
  - `farmer/esp32/spray/control` - Send commands to ESP32
  - `farmer/esp32/spray/status` - Receive status updates
- **Commands**: START, STOP, PAUSE, MODE:MANUAL, MODE:AUTO

### ESP32 Integration Example
```cpp
// ESP32 Arduino code snippet
#include <WiFi.h>
#include <PubSubClient.h>

void callback(char* topic, byte* payload, unsigned int length) {
  String command = "";
  for (int i = 0; i < length; i++) {
    command += (char)payload[i];
  }
  
  if (command == "START") {
    // Start spray system
    digitalWrite(SPRAY_PIN, HIGH);
  } else if (command == "STOP") {
    // Stop spray system
    digitalWrite(SPRAY_PIN, LOW);
  }
}
```

## 🌐 Multi-language Support

The app supports three languages with complete translations:

| Feature | English | Hindi | Marathi |
|---------|---------|-------|---------|
| Welcome | Welcome | स्वागत | स्वागत |
| Disease Detection | Disease Detection | रोग पहचान | रोग ओळख |
| Spray Control | Spray Control | स्प्रे नियंत्रण | स्प्रे नियंत्रण |

## 📊 Features Breakdown

### 1. Disease Detection Screen
- Camera preview with real-time capture
- AI analysis simulation (ready for TensorFlow integration)
- Result display with severity levels
- Direct navigation to spray control

### 2. Spray Control Screen
- Real-time MQTT connection status
- Manual/Auto mode switching
- Live spray status monitoring
- Safety instructions and warnings

### 3. Infection Heatmap
- Color-coded risk visualization
- Interactive sector selection
- Field-wise filtering
- Last updated timestamps

### 4. History & Reports
- Chronological infection records
- Treatment status tracking
- Cost savings analysis
- Export functionality (PDF ready)

## 🎨 Design Philosophy

### Farmer-Centric Design
- **Large Touch Targets**: Minimum 48dp for outdoor use
- **High Contrast Colors**: Excellent visibility in sunlight
- **Minimal Text**: Icon-heavy interface reduces language barriers
- **Simple Navigation**: Intuitive flow with clear back buttons

### Accessibility Features
- Voice-over support ready
- High contrast mode
- Large text options
- One-handed operation optimized

## 🔮 Future Enhancements

### Phase 2 Features
- [ ] TensorFlow Lite integration for offline disease detection
- [ ] Weather API integration
- [ ] Soil moisture sensor integration
- [ ] Push notifications for alerts
- [ ] Cloud data synchronization

### Phase 3 Features
- [ ] Machine learning crop yield prediction
- [ ] Market price integration
- [ ] Community features (farmer network)
- [ ] Advanced analytics dashboard

## 📚 Learning Resources

### Included Documentation
- **`learn-dart.md`** - Complete Dart & Flutter tutorial covering:
  - Dart basics (variables, functions, classes)
  - Flutter widgets and layouts
  - Navigation patterns
  - State management with Provider
  - MQTT client implementation
  - Local storage with Hive
  - Internationalization setup

### Key Learning Topics
1. **Flutter Fundamentals** - Widget tree, build context, lifecycle
2. **State Management** - Provider pattern, ChangeNotifier
3. **IoT Integration** - MQTT protocol, real-time communication
4. **Mobile Development** - Permissions, camera, local storage
5. **Internationalization** - Multi-language app development

## 🧪 Testing

### Manual Testing Checklist
- [ ] App launches successfully
- [ ] Language switching works
- [ ] Navigation between all screens
- [ ] MQTT connection simulation
- [ ] Camera permission handling
- [ ] Local storage functionality

### Demo Data
The app includes realistic mock data for:
- Infection history records
- Cost savings calculations
- Heatmap visualization
- Spray status updates

## 🤝 Contributing

This project serves as a comprehensive learning template for Flutter development with IoT integration. Feel free to:

1. Extend features
2. Improve UI/UX
3. Add real AI/ML integration
4. Enhance IoT connectivity
5. Add more languages

## 📄 License

This project is created for educational purposes and demonstrates Flutter best practices for agricultural IoT applications.

## 📞 Support

For questions about implementation or extending features, refer to the comprehensive `learn-dart.md` guide which covers all concepts used in this project.

---

**Built with ❤️ for the farming community using Flutter & IoT technology**
