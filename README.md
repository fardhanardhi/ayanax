# AyanaX - SpaceX Data Explorer

A modern Flutter demo application that provides comprehensive access to SpaceX data including launches, rockets and ships. Built with featuring a beautiful, responsive UI with smooth animations.

## 🚀 Features

### Core Functionality
- **SpaceX Launches**: Browse and explore SpaceX launch history with detailed information
- **Armada Management**: View and manage SpaceX fleet including rockets and ships
- **Favorites System**: Save your favorite spacecraft and launches for quick access
- **Search & Filter**: Powerful search functionality with real-time filtering
- **User Authentication**: Secure login and registration system
- **Offline Support**: Local data storage with SQLite for offline access
- **Local Data Manipulation**: Create update & delete cached data

### UI/UX Features
- **Modern Design**: Clean, minimalist interface with custom animations
- **Smooth Transitions**: Beautiful page transitions and micro-interactions
- **Grid/List Views**: Toggle between different viewing modes
- **Image Caching**: Efficient image loading and caching system

## 📱 Screenshots

![capture](assets/capture.png)

The app features four main sections:
- **Launches**: SpaceX launch history with mission patches and details
- **Armada**: Fleet management with rockets and ships information
- **Favorites**: Your saved armada
- **Profile**: User account management

## 🏗️ Architecture

### State Management
- **BLoC Pattern**: Uses `flutter_bloc` for predictable state management
- **Cubit**: Lightweight state management for simpler use cases

### Data Flow
1. **Remote Data**: SpaceX API v4 integration
2. **Local Storage**: SQLite database for offline support
3. **Caching**: SharedPreferences for user preferences
4. **Image Caching**: `cached_network_image` for efficient image handling

## 🚀 Getting Started

⚠️ This project is developed using flutter 3.32.2, use fvm for versioning

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/fardhanardhi/ayanax.git
   cd ayanax
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the application**
   ```bash
   flutter run
   ```

### Platform Setup

#### Android
- Minimum SDK version: 21
- Target SDK version: Latest
- No additional configuration required

#### iOS
- iOS 11.0 or higher
- Xcode 12.0 or higher
- No additional configuration required

## 📊 Data Sources

### SpaceX API Integration
The app integrates with SpaceX API v4 endpoints:
- **Launches**: `/launches` - Launch history and upcoming missions
- **Rockets**: `/rockets` - Rocket specifications and details
- **Ships**: `/ships` - Ship information and status

