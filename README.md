# Task Manager App

A modern, feature-rich Flutter-based mobile application for managing daily tasks with cloud synchronization, built using **Back4App** as a Backend-as-a-Service (BaaS) solution.

---

## 📋 Overview

**Task Manager** is a cross-platform mobile application that empowers users to create, manage, and organize their tasks efficiently with a beautiful, modern glassmorphism UI design. The app leverages **Back4App's** cloud infrastructure to provide secure user authentication and real-time data synchronization across devices, eliminating the need for custom backend development.

### Key Highlights:
- ✅ **Modern UI/UX**: Glassmorphism design with dark theme (#0b0f12 to #111417 gradient)
- ✅ **Cloud-Powered**: Real-time sync with Back4App Parse Server
- ✅ **Secure Authentication**: Email-based registration and login
- ✅ **Full CRUD Operations**: Create, Read, Update, Delete tasks seamlessly
- ✅ **Task Prioritization**: Low, Medium, High priority levels
- ✅ **Status Tracking**: Pending, In Progress, Completed statuses
- ✅ **Responsive Design**: Professional fonts (Google Inter) and smooth animations

---

## 🎯 Purpose

This project demonstrates practical implementation of modern mobile development concepts including:
- Cloud service integration (BaaS)
- User authentication and session management
- CRUD operations with real-time database
- State management using Provider pattern
- Modern UI/UX design principles (Glassmorphism)
- Production-ready Flutter application architecture

---

## 📸 Application Screenshots

### 1. Splash Screen
The initial loading screen with glassmorphism logo and smooth animations.

![Splash Screen](screenshots/splash.png)

---

### 2. Login Screen
Secure authentication with email and password validation.

![Login Screen](screenshots/login.png)

---

### 3. Signup Screen
User registration with email validation (supports BITS Pilani WILP student emails).

![Signup Screen](screenshots/signup.png)

---

### 4. Home Screen - Task Dashboard
View all your tasks with priority indicators, status badges, and quick actions.

![Home Screen](screenshots/home.png)

---

### 5. Task Details Screen
Detailed view of individual tasks with edit and delete options.

![Task Details](screenshots/task_details.png)

---

### 6. Add/Edit Task Screen
Create or modify tasks with title, description, priority, status, and due date.

![Add Task](screenshots/add_task.png)

---

## ✨ Features

### 🔐 User Authentication
- **Registration**: Create new accounts with email validation (supports BITS Pilani WILP student emails: `id@wilp.bits-pilani.ac.in`)
- **Login**: Secure authentication with session management
- **Auto-Login**: Persistent sessions - users stay logged in
- **Logout**: Safe session termination with confirmation dialog

### 📝 Task Management (Full CRUD)
- **Create**: Add new tasks with:
  - Title (required)
  - Description (optional)
  - Priority (Low, Medium, High)
  - Status (Pending, In Progress, Completed)
  - Due Date (optional)

- **Read**: View all tasks in an organized list with:
  - Color-coded priority indicators
  - Status badges
  - Completion checkboxes
  - Search and filter capabilities

- **Update**: Edit existing task details with real-time sync

- **Delete**: Remove tasks with confirmation dialog

### ☁️ Cloud Integration
- **Real-time Sync**: All changes instantly sync with Back4App cloud
- **Secure Storage**: User-specific data isolation
- **Automatic Backup**: Cloud-based data persistence
- **Offline Support**: Local caching with sync on reconnection

### 🎨 Modern UI/UX
- **Glassmorphism Design**: Frosted glass effect with backdrop blur
- **Dark Theme**: Professional dark color scheme (#0b0f12 to #111417)
- **Google Fonts**: Inter font family for modern typography
- **Smooth Animations**: Page transitions and micro-interactions
- **Responsive Layout**: Adapts to different screen sizes

---

## 🛠️ Technology Stack

### Frontend
- **Flutter** (3.10+) - Cross-platform UI framework
- **Dart** (3.10+) - Programming language
- **Material Design 3** - UI components
- **Google Fonts** (Inter) - Typography

### Backend (BaaS)
- **Back4App** - Backend-as-a-Service platform
- **Parse Server SDK** (8.0.0) - Cloud database and authentication

### State Management
- **Provider** (6.1.2) - State management solution

### Key Packages
```yaml
dependencies:
  parse_server_sdk_flutter: ^8.0.0  # Back4App integration
  provider: ^6.1.2                   # State management
  google_fonts: 4.0.4                # Typography
```

---

## 🏗️ Project Architecture

The app follows a **clean architecture** pattern with clear separation of concerns:

```
lib/
├── app.dart                    # App entry point with routing
├── main.dart                   # Main function with Back4App initialization
├── secrets.dart                # Back4App credentials (gitignored)
└── src/
    ├── models/                 # Data models
    │   └── task_model.dart     # Task entity with Parse conversion
    ├── providers/              # State management
    │   └── theme_notifier.dart # Theme provider
    ├── screens/                # UI screens
    │   ├── splash_screen.dart  # Initial loading screen
    │   ├── login_screen.dart   # User login
    │   ├── signup_screen.dart  # User registration
    │   ├── home_screen.dart    # Task list dashboard
    │   ├── task_detail_screen.dart  # Task details view
    │   └── task_form_screen.dart    # Add/Edit task form
    ├── services/               # Business logic
    │   ├── back4app_service.dart    # Back4App initialization
    │   ├── auth_service.dart        # Authentication logic
    │   └── task_service.dart        # Task CRUD operations
    ├── utils/                  # Utilities
    │   ├── constants.dart      # App constants
    │   └── validators.dart     # Form validation
    └── widgets/                # Reusable widgets
        ├── app_logo.dart       # App logo component
        ├── glass_container.dart     # Glassmorphism container
        ├── gradient_background.dart # Gradient background
        ├── task_card.dart      # Task list item
        └── confirm_dialog.dart # Confirmation dialog
```

---

## 🔄 Application Flow

1. **App Initialization**
   - Initialize Flutter bindings
   - Connect to Back4App server
   - Test connection health
   - Launch app

2. **Authentication Flow**
   - Check for existing session on splash screen
   - If logged in → Navigate to Home Screen
   - If not logged in → Navigate to Login Screen
   - User can switch between Login/Signup screens

3. **Task Management Flow**
   - Fetch user-specific tasks from Back4App
   - Display tasks in organized list
   - User performs CRUD operations
   - Changes sync automatically to cloud
   - UI updates in real-time

4. **Logout Flow**
   - User clicks logout button
   - Confirmation dialog appears
   - Session cleared from device
   - Navigate back to Login Screen

---

## 🚀 Getting Started

### Prerequisites

Before running this project, ensure you have:

- ✅ **Flutter SDK** (3.10 or higher) - [Install Flutter](https://docs.flutter.dev/get-started/install)
- ✅ **Dart SDK** (3.10 or higher) - Comes with Flutter
- ✅ **Android Studio** or **VS Code** with Flutter extensions
- ✅ **Git** - For version control
- ✅ **Back4App Account** - [Sign up here](https://www.back4app.com)
- ✅ **Android Emulator** or **Physical Device** for testing

### Installation Steps

#### 1. Clone the Repository
```bash
git clone https://github.com/yourusername/task_manager.git
cd task_manager
```

#### 2. Install Dependencies
```bash
flutter pub get
```

#### 3. Verify Flutter Installation
```bash
flutter doctor
```
Ensure all checkmarks are green. Fix any issues reported.

#### 4. Configure Back4App (Important!)
See the [Back4App Configuration](#-back4app-configuration) section below.

#### 5. Run the App
```bash
# For Chrome (Web)
flutter run -d chrome

# For Android Emulator
flutter run -d emulator-5554

# For connected device
flutter run
```

---

## 🔧 Back4App Configuration

### Step 1: Create a Back4App Account
1. Go to [Back4App](https://www.back4app.com)
2. Sign up for a free account
3. Verify your email

### Step 2: Create a New App
1. Click **"Build a new app"**
2. Choose **"Backend as a Service"**
3. Name your app (e.g., "TaskManager")
4. Select a region closest to you
5. Click **"Create"**

### Step 3: Get Your Credentials
1. Go to **App Settings** → **Security & Keys**
2. Copy the following:
   - **Application ID**
   - **Client Key**
   - **Server URL** (usually `https://parseapi.back4app.com`)

### Step 4: Configure the App
1. Create a file named `secrets.dart` in the `lib/` folder:

```dart
// lib/secrets.dart
class Back4AppSecrets {
  static const String applicationId = 'YOUR_APPLICATION_ID_HERE';
  static const String clientKey = 'YOUR_CLIENT_KEY_HERE';
  static const String serverUrl = 'https://parseapi.back4app.com';
}
```

2. Replace `YOUR_APPLICATION_ID_HERE` and `YOUR_CLIENT_KEY_HERE` with your actual credentials.

3. **Important**: Add `secrets.dart` to `.gitignore` to keep credentials private:
```bash
echo "lib/secrets.dart" >> .gitignore
```

### Step 5: Set Up Database Schema (Optional)
Back4App automatically creates the `Task` and `User` classes when you first use the app. However, you can manually create them:

1. Go to **Database** → **Browser**
2. Click **"Create a class"**
3. Create a class named `Task` with columns:
   - `title` (String)
   - `description` (String)
   - `priority` (String)
   - `status` (String)
   - `isCompleted` (Boolean)
   - `dueDate` (Date)
   - `owner` (Pointer to _User)

---```
## 📄 License

This is an **educational project** developed for academic coursework.

**License Type:** Educational Use Only


**Built with ❤️ using Flutter and powered by Back4App**

---

**Note**: This is an educational project demonstrating modern mobile app development with cloud backend integration.
