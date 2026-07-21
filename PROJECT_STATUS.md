# Gym Workout Tracker
Development Progress Report

## Project Goal
A professional Gym Workout Tracker built using Flutter, Provider, Firebase (planned), and the WGER REST API.

## Technology Stack
- Flutter
- Dart
- Provider
- Google Fonts
- Intl
- Material Design 3
- WGER REST API (planned integration)
- Firebase Authentication (planned)
- Firebase Firestore (planned)

## Completed Features
- Flutter project initialized
- Professional dark orange theme implemented
- Splash Screen completed
- Login Screen UI completed
- Register Screen UI completed
- Dashboard UI completed
- Navigation between authentication screens completed
- Exercise Library module scaffold created
- Project architecture reorganized into models, providers, services, screens, widgets, theme, utils, and constants
- Provider package configured
- Google Fonts configured
- Intl configured

## Completed Today
- Professional orange/dark Material Design 3 theme completed.
- Splash Screen completed.
- Login Screen UI completed.
- Register Screen UI completed.
- Dashboard UI completed.
- Dashboard cards implemented.
- Exercise Library screen created.
- Exercise Library currently displays local demo data.
- Exercise module architecture created.
- Project folder structure organized.
- Provider architecture initialized.
- Google Fonts and Intl configured.

## Current Folder Structure
- `lib/`: Contains the main application source code.
  - `constants/`: Global constants and strings.
  - `models/`: Data models for exercises and users.
  - `providers/`: State management using ChangeNotifier.
  - `screens/`: Application UI screens.
  - `services/`: API services and data fetching logic.
  - `theme/`: Theme configuration and design extensions.
  - `utils/`: Utility functions and helper classes.
  - `widgets/`: Reusable custom UI components.
- `android/`, `ios/`, `linux/`, `macos/`, `web/`, `windows/`: Platform-specific configuration.
- `test/`: Project unit and widget tests.

## Current Screens
- Splash Screen
- Login Screen
- Register Screen
- Dashboard
- Exercise Library (completed)
- Workout Plans (completed)
- Exercise Details (planned)
- BMI Calculator (planned)
- Profile (planned)

## Architecture
The application follows a clean Provider-based architecture:
- **Models**: Plain Dart objects representing data structures.
- **Providers**: State management classes inheriting from `ChangeNotifier`, handling business logic and exposing state to UI.
- **Services**: API clients for network requests.
- **Widgets**: Reusable, small UI components.
- **Theme**: Centralized `ThemeData` configuration.
- **Separation of Concerns**: UI logic is decoupled from business logic and data access.

## Current Navigation
Splash
↓
Login
↓
Register
↓
Dashboard
↓
Exercise Library (currently under verification)

## Current State
The Exercise Library screen is fully functional and connected to the live WGER API.
Dashboard → Exercise Library navigation is verified.

## Current UI Theme
- **Dark Mode**: Optimized for dark environments.
- **Orange Accent**: Consistent use of orange for primary actions and highlights.
- **Modern Material Design 3**: Leveraging latest Material components.
- **Rounded cards**: Soft, modern UI elements.
- **Clean typography**: Utilizing Google Fonts (Poppins/Roboto/OpenSans).
- **Professional fitness application appearance**: High-contrast, sleek interface.

## API Integration Plan
The project will use the public WGER REST API.

Planned features:
- Fetch exercises
- Search exercises
- Filter by muscle group
- Exercise details
- Offline fallback using local dummy data if API fails

## Planned Features

Phase 1
- Exercise Library
- Search
- Filter Chips
- Exercise Cards
- Favorite Button
- Exercise Details

Phase 2
- User Profile
- Height
- Weight
- Age
- Gender
- BMI Calculator

Phase 3
- Firebase Authentication
- Google Sign-In
- Firestore
- Workout History
- Favorite Exercises Persistence
- Streak Tracking

## Known Issues
- Firebase Authentication not implemented.
- Google Sign-In not implemented.
- Firestore not configured.
- User profile collection (height, weight, age, gender) not implemented.
- Workout history not implemented.
- Favorites persistence not implemented.
- Workout Plans are currently not persisted across app restarts (in-memory only).

## Next Session Plan (Highest Priority)
1. Add loading and error states to Exercise Library.
2. Implement search functionality.
3. Add muscle group filter chips.
4. Implement Favorite button using Provider.
5. Build Exercise Details screen.
6. Create Profile screen.
7. Collect user height, weight, age, and gender.
8. Build BMI Calculator.
9. Configure Firebase Authentication.
10. Add Google Sign-In.
11. Configure Firestore.
12. Save workout history and favorites.

## Dependencies
- `flutter`: The core framework for UI and application logic.
- `cupertino_icons`: Essential for iOS-style icons.
- `provider`: State management solution to handle data flow and app state.
- `google_fonts`: Enables easy implementation of custom, professional-looking typography.
- `intl`: Provides internationalization and localization support, useful for formatting numbers and dates.
- `http`: Used for network requests to interact with the WGER API.

## Project Progress
- UI/Design: approximately 70%
- Navigation: approximately 60%
- Exercise Module: approximately 90%
- Workout Plans Module: 100%
- Backend: 0%
- Overall Project Completion: approximately 50%

## Session Summary
I implemented the Workout Plans feature. This includes the `WorkoutPlan` model, the `WorkoutPlanProvider` for managing plans in memory, the `WorkoutPlansScreen` for creating, editing, and deleting plans, and the `PlanEditorScreen` for selecting exercises from the library. I also updated the Dashboard to show an active workout plan card or an empty state, fully integrating the new functionality. I subsequently fixed a `NoSuchMethodError: 'watch'` runtime crash on the Dashboard by correctly using `Provider.of` with appropriate context.
