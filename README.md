# Finora - Personal Finance Management App

A comprehensive Flutter app for managing personal finances, EMI tracking, expense management, and CIBIL score insights with a friendly AI assistant.

## Features

### 🎨 **Beautiful UI & Animations**
- Modern, clean design with neumorphic elements
- Smooth animations using Flutter Animate
- Lottie animations for the AI mascot
- Gradient backgrounds and soft shadows
- Responsive design for all screen sizes

### 🤖 **AI Assistant (FinBot)**
- Interactive robot mascot with dialogue bubbles
- Context-aware tips and guidance
- Smooth animations and gestures
- Appears on every screen with relevant messages

### 📱 **Screens**
1. **Splash Screen** - Animated logo entrance with gradient background
2. **Login Screen** - Animated text fields and bouncing login button
3. **Signup Screen** - Smooth transitions with additional fields
4. **Home Screen** - Bottom navigation with dashboard, EMI, expenses, and profile
5. **Dashboard** - Financial overview with animated cards
6. **EMI Management** - Track and manage loan payments
7. **Expense Tracking** - Monitor daily spending by categories
8. **Profile** - User settings and CIBIL score display

### 🏗️ **Clean Architecture**
- **Presentation Layer**: BLoC pattern for state management
- **Domain Layer**: Entities, repositories, and use cases
- **Data Layer**: Local data sources and models
- **Core Layer**: Theme, constants, utilities, and error handling

### 💾 **Local Storage**
- SQLite database for data persistence
- User authentication and session management
- EMI records and expense tracking
- CIBIL score history

## Getting Started

### Prerequisites
- Flutter SDK (3.9.2 or higher)
- Dart SDK
- Android Studio / VS Code
- Android/iOS device or emulator

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd finora
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

### Dependencies

- **UI & Animations**: `flutter_animate`, `lottie`, `google_fonts`
- **State Management**: `flutter_bloc`, `equatable`
- **Local Storage**: `sqflite`, `path`, `shared_preferences`
- **Navigation**: `go_router`
- **Utils**: `intl`

## Project Structure

```
lib/
├── core/
│   ├── constants/          # App constants
│   ├── theme/             # App theme and colors
│   ├── utils/             # Validators, database helper
│   └── errors/            # Error handling
├── features/
│   ├── auth/              # Authentication feature
│   ├── dashboard/         # Dashboard feature
│   ├── emi/              # EMI management feature
│   ├── expenses/         # Expense tracking feature
│   └── profile/          # Profile management feature
├── shared/
│   ├── widgets/          # Reusable widgets
│   └── animations/       # Animation utilities
└── main.dart             # App entry point
```

## Design Guidelines

### Colors
- **Primary Blue**: #2563EB
- **Secondary Blue**: #3B82F6
- **Primary Green**: #10B981
- **Secondary Green**: #34D399
- **White**: #FFFFFF
- **Gray Scale**: #F3F4F6 to #111827

### Typography
- **Primary Font**: Poppins (Headings)
- **Secondary Font**: Inter (Body text)
- **Weights**: Regular, Medium (500), SemiBold (600), Bold (700)

### Components
- **Border Radius**: 12px (small), 16px (large)
- **Padding**: 8px (small), 16px (default), 24px (large)
- **Shadows**: Soft, subtle shadows for depth
- **Animations**: 300ms (short), 500ms (medium), 800ms (long)

## Features in Detail

### Authentication
- Email and password validation
- Secure local storage
- Session management
- Smooth login/signup transitions

### Dashboard
- Financial overview cards
- Quick action buttons
- Recent transactions
- Animated statistics

### EMI Management
- Track multiple loans
- EMI calculation
- Payment history
- Due date reminders

### Expense Tracking
- Category-based spending
- Monthly budget tracking
- Visual expense breakdown
- Recent transaction history

### Profile & Settings
- User information display
- CIBIL score tracking
- Settings menu
- Secure logout

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests if applicable
5. Submit a pull request

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Acknowledgments

- Flutter team for the amazing framework
- Lottie for beautiful animations
- Google Fonts for typography
- The open-source community for inspiration

---

**Finora** - Your Personal Finance Assistant 🤖💰