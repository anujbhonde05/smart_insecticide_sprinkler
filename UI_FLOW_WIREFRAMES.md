# Farmer App - UI Flow & Wireframes

## App Flow Diagram

```
┌─────────────┐     ┌─────────────┐     ┌─────────────┐
│   Splash    │────▶│   Login     │────▶│ Language    │
│   Screen    │     │   Screen    │     │ Selection   │
└─────────────┘     └─────────────┘     └─────────────┘
                                               │
                                               ▼
┌─────────────────────────────────────────────────────────────┐
│                    Dashboard                                │
│  ┌─────────┐  ┌─────────┐  ┌─────────┐  ┌─────────┐      │
│  │Disease  │  │ Spray   │  │Heatmap  │  │History  │      │
│  │Detection│  │Control  │  │         │  │         │      │
│  └─────────┘  └─────────┘  └─────────┘  └─────────┘      │
│  ┌─────────┐  ┌─────────┐                                │
│  │Reports  │  │Settings │                                │
│  │         │  │         │                                │
│  └─────────┘  └─────────┘                                │
└─────────────────────────────────────────────────────────────┘
       │           │           │           │           │
       ▼           ▼           ▼           ▼           ▼
┌─────────┐ ┌─────────┐ ┌─────────┐ ┌─────────┐ ┌─────────┐
│Camera   │ │Manual   │ │Colored  │ │Past     │ │Cost     │
│Disease  │ │Auto     │ │Map      │ │Infection│ │Savings  │
│Detect   │ │Control  │ │View     │ │List     │ │Report   │
└─────────┘ └─────────┘ └─────────┘ └─────────┘ └─────────┘
```

## Screen Wireframes

### 1. Splash Screen
```
┌─────────────────────────┐
│                         │
│      🌾 FARMER APP      │
│                         │
│    Smart Farming        │
│     Made Simple         │
│                         │
│      Loading...         │
│                         │
└─────────────────────────┘
```

### 2. Login Screen
```
┌─────────────────────────┐
│    🌾 Welcome Back      │
│                         │
│  ┌─────────────────┐    │
│  │   Username      │    │
│  └─────────────────┘    │
│  ┌─────────────────┐    │
│  │   Password      │    │
│  └─────────────────┘    │
│                         │
│  ┌─────────────────┐    │
│  │     LOGIN       │    │
│  └─────────────────┘    │
│                         │
│      🌐 Language        │
│                         │
└─────────────────────────┘
```

### 3. Language Selection
```
┌─────────────────────────┐
│   Choose Language       │
│                         │
│  ┌─────────────────┐    │
│  │  🇬🇧 English    │    │
│  └─────────────────┘    │
│  ┌─────────────────┐    │
│  │  🇮🇳 हिंदी       │    │
│  └─────────────────┘    │
│  ┌─────────────────┐    │
│  │  🇮🇳 मराठी       │    │
│  └─────────────────┘    │
│                         │
│  ┌─────────────────┐    │
│  │    CONTINUE     │    │
│  └─────────────────┘    │
└─────────────────────────┘
```

### 4. Dashboard (Main Screen)
```
┌─────────────────────────┐
│ 🌾 Farmer App    🌐 EN  │
├─────────────────────────┤
│                         │
│ ┌─────────┐ ┌─────────┐ │
│ │   📷    │ │   🚿    │ │
│ │ Disease │ │ Spray   │ │
│ │ Detect  │ │ Control │ │
│ └─────────┘ └─────────┘ │
│                         │
│ ┌─────────┐ ┌─────────┐ │
│ │   🗺️    │ │   📝    │ │
│ │ Heat    │ │ History │ │
│ │ Map     │ │         │ │
│ └─────────┘ └─────────┘ │
│                         │
│ ┌─────────┐ ┌─────────┐ │
│ │   📊    │ │   ⚙️    │ │
│ │ Reports │ │Settings │ │
│ │         │ │         │ │
│ └─────────┘ └─────────┘ │
└─────────────────────────┘
```

### 5. Disease Detection Screen
```
┌─────────────────────────┐
│ ⬅️ Disease Detection     │
├─────────────────────────┤
│                         │
│ ┌─────────────────────┐ │
│ │                     │ │
│ │    📷 CAMERA       │ │
│ │     PREVIEW        │ │
│ │                     │ │
│ │                     │ │
│ └─────────────────────┘ │
│                         │
│ ┌─────────────────────┐ │
│ │   📸 CAPTURE       │ │
│ └─────────────────────┘ │
│                         │
│ Status: Ready to scan   │
│                         │
└─────────────────────────┘
```

### 6. Spray Control Screen
```
┌─────────────────────────┐
│ ⬅️ Spray Control         │
├─────────────────────────┤
│                         │
│ 📶 MQTT: Connected      │
│                         │
│ ┌─────────────────────┐ │
│ │   🚿 MANUAL MODE    │ │
│ └─────────────────────┘ │
│                         │
│ ┌─────────────────────┐ │
│ │   🤖 AUTO MODE      │ │
│ └─────────────────────┘ │
│                         │
│ Current Status:         │
│ ⭕ Spraying Stopped     │
│                         │
│ ┌─────────────────────┐ │
│ │   ⚡ START SPRAY    │ │
│ └─────────────────────┘ │
└─────────────────────────┘
```

### 7. Heat Map Screen
```
┌─────────────────────────┐
│ ⬅️ Infection Heat Map    │
├─────────────────────────┤
│                         │
│ ┌─────────────────────┐ │
│ │ 🟥🟥🟨🟨🟩🟩🟩🟩    │ │
│ │ 🟥🟥🟨🟨🟩🟩🟩🟩    │ │
│ │ 🟨🟨🟨🟩🟩🟩🟩🟩    │ │
│ │ 🟨🟩🟩🟩🟩🟩🟩🟩    │ │
│ │ 🟩🟩🟩🟩🟩🟩🟩🟩    │ │
│ └─────────────────────┘ │
│                         │
│ Legend:                 │
│ 🟥 High Risk            │
│ 🟨 Medium Risk          │
│ 🟩 Low Risk             │
│                         │
│ Last Updated: 2h ago    │
└─────────────────────────┘
```

### 8. History Screen
```
┌─────────────────────────┐
│ ⬅️ Infection History     │
├─────────────────────────┤
│                         │
│ ┌─────────────────────┐ │
│ │ 📅 Sep 12, 2025     │ │
│ │ 🟨 Medium Infection │ │
│ │ Field: A-Block      │ │
│ └─────────────────────┘ │
│                         │
│ ┌─────────────────────┐ │
│ │ 📅 Sep 10, 2025     │ │
│ │ 🟥 High Infection   │ │
│ │ Field: B-Block      │ │
│ └─────────────────────┘ │
│                         │
│ ┌─────────────────────┐ │
│ │ 📅 Sep 08, 2025     │ │
│ │ 🟩 Low Infection    │ │
│ │ Field: C-Block      │ │
│ └─────────────────────┘ │
└─────────────────────────┘
```

### 9. Reports Screen
```
┌─────────────────────────┐
│ ⬅️ Cost Savings Report   │
├─────────────────────────┤
│                         │
│ 💰 Monthly Savings      │
│                         │
│ Traditional: ₹15,000    │
│ Smart Spray: ₹8,500     │
│ ✅ Saved: ₹6,500       │
│                         │
│ 📊 Efficiency           │
│ Pesticide Usage: ↓43%   │
│ Crop Health: ↑25%       │
│                         │
│ 🌱 Environmental        │
│ Reduced Chemical: 65%   │
│ Water Saved: 1200L      │
│                         │
│ ┌─────────────────────┐ │
│ │  📄 EXPORT PDF     │ │
│ └─────────────────────┘ │
└─────────────────────────┘
```

## Key Design Principles

### 1. **Big Icons & Minimal Text**
- Large, clear icons (📷, 🚿, 🗺️, 📊) for easy outdoor viewing
- Minimal text with clear labels
- High contrast colors for sunlight visibility

### 2. **Farmer-Friendly Navigation**
- Simple grid layout on dashboard
- Clear back navigation arrows
- Intuitive icon meanings

### 3. **Outdoor Accessibility**
- Large touch targets (minimum 48dp)
- High contrast text and backgrounds
- Simple, distraction-free layouts
- Clear status indicators

### 4. **Language Support**
- Language toggle accessible from any screen
- Support for English, Hindi, and Marathi
- Icon-heavy design reduces translation dependency

### 5. **IoT Integration Ready**
- MQTT connection status clearly visible
- Real-time spray control feedback
- Clear manual/auto mode distinction