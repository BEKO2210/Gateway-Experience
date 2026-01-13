# Gateway Experience

<p align="center">
  <img src="assets/icon/icon_2.png" alt="Gateway Experience Logo" width="150" height="150">
</p>

<p align="center">
  <strong>Explore expanded states of consciousness through binaural beats and proven meditation techniques.</strong>
</p>

<p align="center">
  <a href="https://flutter.dev"><img src="https://img.shields.io/badge/Flutter-3.10+-02569B?style=for-the-badge&logo=flutter&logoColor=white" alt="Flutter"></a>
  <a href="https://dart.dev"><img src="https://img.shields.io/badge/Dart-3.10+-0175C2?style=for-the-badge&logo=dart&logoColor=white" alt="Dart"></a>
  <a href="https://opensource.org/licenses/MIT"><img src="https://img.shields.io/badge/License-MIT-green?style=for-the-badge" alt="License: MIT"></a>
  <a href="https://android.com"><img src="https://img.shields.io/badge/Platform-Android-3DDC84?style=for-the-badge&logo=android&logoColor=white" alt="Platform: Android"></a>
</p>

<p align="center">
  <a href="#features">Features</a> •
  <a href="#focus-levels">Focus Levels</a> •
  <a href="#installation">Installation</a> •
  <a href="#building">Building</a> •
  <a href="#technology">Technology</a> •
  <a href="#contributing">Contributing</a>
</p>

---

## About

Gateway Experience is a meditation app based on the declassified CIA document ["Analysis and Assessment of Gateway Process"](https://www.cia.gov/readingroom/docs/CIA-RDP96-00788R001700210016-5.pdf) from 1983. The app uses **binaural beats** and **Hemi-Sync technology** to help users achieve altered states of consciousness through progressive Focus Levels.

> **Note:** This app is for educational and meditation purposes. Always use stereo headphones for binaural beats to work effectively.

## Features

- **Real-time Binaural Beat Generation** - Pure sine wave synthesis with precise frequency control
- **Progressive Focus Levels** - Structured journey from Focus 3 to Focus 12
- **Comprehensive Theory Modules** - Learn the science and techniques behind each level
- **Guided Sessions** - Audio sessions with detailed instructions
- **Background Audio** - Continue sessions while using other apps
- **Offline Support** - No internet connection required
- **Multi-language** - German and English localization
- **Dark Theme** - Eye-friendly interface for meditation

## Focus Levels

| Level | Name | State | Frequency |
|-------|------|-------|-----------|
| **Focus 3** | Introduction | Relaxed awareness (Alpha) | 10 Hz |
| **Focus 10** | Mind Awake, Body Asleep | Deep relaxation (Theta) | 5 Hz |
| **Focus 12** | Expanded Awareness | Enhanced perception (Gamma) | 40 Hz |
| **Focus 15** | No Time | *Coming Soon* | - |
| **Focus 21** | Other Energy Systems | *Coming Soon* | - |

### Techniques Included

- **Energy Conversion Box** - Mental clearing visualization
- **Resonant Tuning** - Breathing and vocalization technique
- **Gateway Affirmation** - Statement of intent
- **Progressive Relaxation** - Systematic body relaxation
- **Energy Balloon (REBAL)** - Protective energy visualization
- **Problem Solving** - Accessing insights in expanded states
- **Patterning** - Programming desired outcomes
- **Color Breathing** - Energy work with colors
- **Energy Bar Tool** - Focused consciousness tool

## Screenshots

<p align="center">
  <i>Screenshots coming soon</i>
</p>

## Installation

### Prerequisites

- [Flutter](https://flutter.dev/docs/get-started/install) 3.10 or higher
- Android Studio or VS Code with Flutter extensions
- Android device or emulator (API 21+)

### Setup

```bash
# Clone the repository
git clone https://github.com/BEKO2210/Gateway-Experience.git
cd Gateway-Experience

# Install dependencies
flutter pub get

# Generate localization files
flutter gen-l10n

# Run the app
flutter run
```

## Building

### Debug Build

```bash
flutter build apk --debug
```

### Release Build

```bash
flutter build apk --release
```

### App Bundle (for Play Store)

```bash
flutter build appbundle --release
```

The release builds require signing configuration. See [Android deployment](https://docs.flutter.dev/deployment/android) for details.

## Technology

### Architecture

```
lib/
├── core/
│   ├── audio/          # Binaural beat generation
│   ├── models/         # Data models
│   ├── router/         # Navigation
│   └── services/       # Business logic
├── features/
│   ├── home/           # Home screen
│   ├── focus_level/    # Level selection
│   ├── theory/         # Theory modules
│   └── session/        # Audio sessions
└── l10n/               # Localization
```

### Key Technologies

| Technology | Purpose |
|------------|---------|
| **Flutter** | Cross-platform UI framework |
| **flutter_pcm_sound** | Real-time audio synthesis |
| **audio_service** | Background audio playback |
| **go_router** | Declarative navigation |
| **SharedPreferences** | Local data persistence |

### Audio Generation

The app generates binaural beats in real-time using PCM audio synthesis:

- **Carrier Frequency:** 200 Hz (base tone)
- **Beat Frequencies:** 5-40 Hz (depending on Focus Level)
- **Sample Rate:** 44,100 Hz
- **Bit Depth:** 16-bit stereo

```dart
// Binaural beat formula
leftChannel = sin(2π × carrierFrequency × t)
rightChannel = sin(2π × (carrierFrequency + beatFrequency) × t)
```

## Project Structure

```
Gateway-Experience/
├── android/                # Android platform code
├── assets/
│   └── icon/              # App icons
├── lib/                   # Dart source code
├── store_listing/         # Play Store metadata
├── PRIVACY_POLICY.md      # Privacy policy
└── README.md              # This file
```

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## Disclaimer

This application is intended for educational and personal meditation purposes only. The Gateway Experience techniques are based on historical documents and research. This app is not affiliated with The Monroe Institute or the CIA.

**Important:** Binaural beats require stereo headphones to be effective. Do not use while driving or operating machinery.

## Acknowledgments

- Based on the [Gateway Process](https://www.cia.gov/readingroom/docs/CIA-RDP96-00788R001700210016-5.pdf) methodology
- Inspired by The Monroe Institute's Hemi-Sync technology
- Built with [Flutter](https://flutter.dev)

---

<p align="center">
  Made with ❤️ for consciousness exploration
</p>
