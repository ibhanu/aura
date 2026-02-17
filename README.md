<p align="center">
  <h1 align="center">✨ AURA</h1>
  <p align="center"><strong>Find Your Frequency</strong></p>
  <p align="center">
    A modern, open-source dating app built with Flutter & Supabase.<br/>
    Beautiful dark UI · Card-based discovery · Freemium model · Clean architecture
  </p>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-3.32-blue?logo=flutter" alt="Flutter"/>
  <img src="https://img.shields.io/badge/Dart-3.8-blue?logo=dart" alt="Dart"/>
  <img src="https://img.shields.io/badge/Supabase-Backend-green?logo=supabase" alt="Supabase"/>
  <img src="https://img.shields.io/badge/State-GetX-purple" alt="GetX"/>
  <img src="https://img.shields.io/badge/License-MIT-yellow" alt="License"/>
</p>

---

## 📱 Screenshots

<p align="center">
  <img src="screenshots/welcome.png" width="200" alt="Welcome Screen"/>
  &nbsp;&nbsp;
  <img src="screenshots/login.png" width="200" alt="Login Screen"/>
  &nbsp;&nbsp;
  <img src="screenshots/discovery.png" width="200" alt="Discovery Screen"/>
</p>

<p align="center">
  <img src="screenshots/likes.png" width="200" alt="Likes Screen"/>
  &nbsp;&nbsp;
  <img src="screenshots/chat.png" width="200" alt="Chat Screen"/>
  &nbsp;&nbsp;
  <img src="screenshots/profile.png" width="200" alt="Profile Screen"/>
</p>

---

## ✨ Features

### 🔐 Authentication
- **Phone + OTP** — Passwordless authentication via phone number and one-time passcode
- **Social Login** — Continue with Google or Apple for quick onboarding
- **Animated Welcome Carousel** — Beautiful full-screen onboarding slides with parallax background images

### 💖 Discovery
- **Card Swiping** — Tinder-style swipe right to like, left to pass, or super like
- **Rich Profiles** — View photos (carousel with tap navigation), bio, interests, stats (height, zodiac, education, pets), and what they're looking for
- **Smart Filters** — Filter by desires, interests, distance, city, age range, and verified status
- **Profile Details Sheet** — Draggable bottom sheet for a deep dive into someone's profile

### 💘 Likes
- **See Who Likes You** — Grid view of users who've expressed interest
- **Freemium Blur** — Non-premium users see blurred photos with a CTA to upgrade
- **Premium Unlock** — Aura Gold subscribers get full visibility

### 💬 Chat
- **New Matches Carousel** — Horizontal scroll of recent matches at the top
- **Conversations List** — All active chats with avatar, name, last message, and timestamp

### 👤 Profile & Settings
- **Profile Completion Meter** — Visual progress ring showing how complete your profile is
- **Edit Profile** — Update photos (drag & drop reordering), bio, interests, desires, and vitals
- **Premium Subscriptions** — Aura Gold with plans for 1 week, 1 month, and 6 months
- **Safety & Privacy** — Community guidelines, safety tips, privacy toggles (distance visibility, read receipts), and block list management
- **Notifications & Help** — Configurable notification preferences and support access

### 🎨 Onboarding
- **5-step guided setup** — Name → Birthday → Gender → Interests → Photos
- **Progress indicator** — Visual step tracker with smooth page transitions

---

## 🏗️ Architecture

Aura follows a **clean architecture** pattern, keeping concerns clearly separated:

```
lib/
├── core/
│   ├── di/              # Dependency injection (get_it)
│   ├── res/             # Theme, colors, routes, constants
│   └── utils/           # Shared utilities
├── features/
│   ├── auth/
│   │   ├── data/        # AuthServiceImpl (Supabase integration)
│   │   ├── domain/      # AuthService interface, models
│   │   └── presentation/# SplashScreen, WelcomeScreen, LoginScreen, controllers
│   ├── onboarding/
│   │   └── presentation/# Multi-step onboarding flow
│   ├── home/
│   │   ├── domain/      # DiscoveryProfile model
│   │   └── presentation/# HomeScreen (card swiping), ProfileDetailsScreen, MainNavigationContainer
│   ├── likes/
│   │   └── presentation/# LikesScreen (freemium grid)
│   ├── chat/
│   │   └── presentation/# ChatListScreen
│   └── profile/
│       └── presentation/# ProfileScreen, EditProfileScreen, PremiumScreen, SafetyScreen
└── main.dart            # App entry point, Supabase init, routing
```

Each feature follows the **data → domain → presentation** layered approach:
- **Data** — Service implementations, API calls, local storage
- **Domain** — Interfaces, models, business logic
- **Presentation** — Screens, widgets, controllers (GetX)

---

## 🛠️ Tech Stack

| Layer | Technology | Purpose |
|-------|-----------|---------|
| **Framework** | Flutter 3.32 | Cross-platform UI |
| **Backend** | Supabase | Auth, database, real-time |
| **State Management** | GetX | Reactive state, routing, DI |
| **Dependency Injection** | get_it | Service locator pattern |
| **Typography** | Google Fonts (Outfit) | Modern, clean typeface |
| **Images** | Cached Network Image | Efficient image loading & caching |
| **Animations** | flutter_animate, Lottie | Micro-interactions & rich animations |
| **UI Effects** | glassmorphism_ui | Frosted glass card effects |
| **Icons** | Flutter SVG | Scalable vector icons |
| **Dates** | intl | Date formatting & i18n |

---

## 🎨 Design System

Aura uses a cohesive dark theme with vibrant accent colors:

| Token | Value | Usage |
|-------|-------|-------|
| `primaryColor` | `#E94057` | Buttons, action highlights, gradients |
| `secondaryColor` | `#F27121` | Gradient endpoints, accents |
| `backgroundColor` | `#0F0F13` | App background |
| `cardColor` | `#1C1C23` | Cards, input fields, surfaces |
| `auraGradient` | `#E94057 → #F27121` | CTAs, premium badges, highlights |

**Font:** Outfit (via Google Fonts) — clean, modern, geometric sans-serif.

---

## 🚀 Getting Started

### Prerequisites
- Flutter SDK `>=3.32.0` ([install guide](https://flutter.dev/docs/get-started/install))
- A Supabase project ([create one free](https://supabase.com))
- iOS Simulator / Android Emulator or physical device

### Setup

1. **Clone the repository**
   ```bash
   git clone https://github.com/ibhanu/aura.git
   cd aura
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Configure Supabase**

   Open `lib/main.dart` and replace the placeholder credentials:
   ```dart
   final supabase = await Supabase.initialize(
     url: 'YOUR_SUPABASE_URL',       // ← Your project URL
     anonKey: 'YOUR_SUPABASE_ANON_KEY', // ← Your anon/public key
   );
   ```

4. **Run the app**
   ```bash
   flutter run
   ```

> [!NOTE]
> The auth service currently uses **mock implementations** (simulated delays, no real Supabase auth calls) so you can explore the full UI without a live backend. Replace `AuthServiceImpl` with real Supabase auth when ready for production.

---

## 📂 Project Structure

```
aura_mobile/
├── lib/
│   ├── core/                  # Shared infrastructure
│   ├── features/              # Feature modules
│   └── main.dart              # Entry point
├── screenshots/               # App screenshots for README
├── assets/                    # Images, SVGs, Lottie files
├── pubspec.yaml               # Dependencies
└── README.md
```

---

## 🤝 Contributing

Contributions are welcome! Here's how to get started:

1. **Fork** this repository
2. **Create a branch** for your feature: `git checkout -b feature/amazing-feature`
3. **Commit** your changes: `git commit -m 'Add amazing feature'`
4. **Push** to the branch: `git push origin feature/amazing-feature`
5. **Open a Pull Request**

### Areas to Contribute
- 🔌 **Backend integration** — Wire up real Supabase auth, database, and storage
- 💬 **Real-time chat** — Implement WebSocket-based messaging with Supabase Realtime
- 🔔 **Push notifications** — Match alerts, message notifications
- 🌐 **Localization** — Add support for multiple languages
- 🧪 **Testing** — Unit tests, widget tests, integration tests
- ♿ **Accessibility** — Screen reader support, semantic labels
- 🎨 **UI polish** — New animations, transitions, and design refinements

---

## 📄 License

This project is open source and available under the [MIT License](LICENSE).

---

<p align="center">
  <strong>Built with ❤️ and Flutter</strong><br/>
  <sub>If you find this project useful, please consider giving it a ⭐</sub>
</p>
