# Shared Preferences Demo

A Flutter project demonstrating how to use `shared_preferences` for persistent data storage, specifically for managing a login session.

## Features

- **Splash Screen**: A temporary screen that appears when the app starts. It checks the user's login status.
- **Login Persistence**: Uses `shared_preferences` to remember if a user has logged in, so they don't have to re-login every time the app opens.
- **Navigation Logic**: Automatically routes the user to either the Login page or the Home page based on their saved session state.

## How it works

1.  **Splash Screen (`splashscreen.dart`)**:
    - On initialization, it retrieves a boolean value (`Splashscreen.loggedIn`) from `SharedPreferences`.
    - If `true`, it navigates to the Home Page after a 5-second delay.
    - If `false` (or null), it navigates to the Login Page after a 5-second delay.

2.  **Login Page (`sharedp.dart`)**:
    - Contains text fields for Email and Password.
    - When the "Login" button is pressed, it sets `Splashscreen.loggedIn` to `true` in `SharedPreferences` and navigates to the Home Page.

3.  **Home Page (`main.dart`)**:
    - The main landing page after a successful login.

## Getting Started

### Prerequisites

- Flutter SDK
- Android Studio / VS Code

### Installation

1.  Clone the repository:
    ```bash
    git clone <repository-url>
    ```
2.  Navigate to the project directory:
    ```bash
    cd sharedprefone
    ```
3.  Install dependencies:
    ```bash
    flutter pub get
    ```
4.  Run the app:
    ```bash
    flutter run
    ```

## Dependencies

- [shared_preferences](https://pub.dev/packages/shared_preferences): Used for reading and writing simple key-value pairs to persistent storage.
