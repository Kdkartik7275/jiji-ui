# Learn with Jiji - AI Learning Companion

## About the Screen

This is the landing screen for "Learn with Jiji," an AI-driven learning companion platform. It serves as the main interface where users can explore learning resources.

## Technical Implementation

### Architecture

- Feature-based folder structure (features/landing)
- Separated widgets for reusability
- Custom theme system with dedicated theme files

### UI Components

- landing_view.dart - Main screen implementation
- search_field.dart - Custom search widget
- jiji_says_card.dart - AI message display card
- resource_row.dart - Learning resource cards
- bullet_point.dart - List item widget
- rounded_container.dart - Reusable container component

### Theming

- Centralized color scheme (colors.dart)
- Custom widget themes (app bar, buttons, text fields)
- Consistent typography (texttheme.dart)

## How I Used AI Tools

- Code organization and naming suggestions
- This README documentation

## Project Structure

```
jiji_assignment/
├── lib/
│   ├── main.dart
│   ├── common/
│   │   └── containers/
│   │       └── rounded_container.dart
│   ├── core/
│   │   ├── constants/
│   │   │   ├── app_images.dart
│   │   │   └── colors.dart
│   │   └── utils/
│   │       └── theme/
│   │           ├── widget_theme/
│   │           │   ├── appbar_theme.dart
│   │           │   ├── elevated_button_theme.dart
│   │           │   ├── textfield_theme.dart
│   │           │   └── texttheme.dart
│   │           └── theme.dart
│   └── features/
│       └── landing/
│           ├── view/
│           │   └── landing_view.dart
│           └── widgets/
│               ├── bullet_point.dart
│               ├── jiji_says_card.dart
│               ├── resource_row.dart
│               └── search_field.dart
├── assets/
├── android/
└── ios/
```

## Running the App

### Prerequisites

- Flutter SDK (3.0 or higher)
- Android Studio / VS Code with Flutter extensions
- Android device or emulator

```bash
# Clone the repository
git clone https://github.com/Kdkartik7275/jiji-ui.git

# Navigate to project directory
cd jiji_assignment

# Get dependencies
flutter pub get

# Run the app
flutter run
```

## Building APK

```bash
flutter build apk --release
```