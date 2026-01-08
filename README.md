# AI Assistant Project 🤖✨

A powerful and visually stunning AI Assistant application built with Flutter. This app combines advanced chat capabilities with cutting-edge image generation, providing a seamless and premium AI experience.

## ✨ Features

- **💬 AI Chat Assistant**: Engage in intelligent conversations powered by OpenRouter (Gemini/Mimo models).
- **🎨 AI Image Generation**: Create stunning visual masterpieces for free using the Flux model via Pollinations.ai.
- **🔐 Secure Authentication**: Robust user sign-in and sign-up powered by Firebase.
- **🌓 Dynamic Themes**: Beautifully crafted Light and Dark modes that adapt to your preference.
- **💾 Image Management**: Easily download your AI-generated art to your local gallery or share it with friends.
- **✨ Premium UI/UX**: Modern design with glassmorphism, smooth animations (Flutter Animate), and intuitive navigation.
- **💡 Prompt Suggestions**: Get inspired with built-in creative prompts for both chat and image generation.

## 🏗️ Architecture

The project follows a clean, modular structure inspired by the **MVC (Model-View-Controller)** pattern, leveraging **GetX** for efficient state management.

- **`lib/apis`**: Handles all network communication with external AI services (OpenRouter, Pollinations.ai).
- **`lib/controllers`**: Contains the business logic and state management for each feature.
- **`lib/screen`**: The presentation layer, organized by feature (Chat, Image, Auth, etc.).
- **`lib/widget`**: Reusable UI components to ensure a consistent look and feel.
- **`lib/model`**: Defines the data structures used throughout the app.
- **`lib/helper`**: Utility classes, global constants, and theme configurations.
- **`lib/services`**: Core background services like Firebase Authentication.

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (latest version recommended)
- Firebase Account
- OpenRouter API Key

### Setup

1.  **Clone the repository**:
    ```bash
    git clone https://github.com/Drrivannn/ai_assistant_project.git
    ```
2.  **Install dependencies**:
    ```bash
    flutter pub get
    ```
3.  **Firebase Configuration**:
    - Set up a new Flutter project in the Firebase Console.
    - Download and add the configuration files (`google-services.json` for Android, `GoogleService-Info.plist` for iOS).
4.  **API Keys**:
    - Add your OpenRouter API key in `lib/helper/global.dart`.
5.  **Run the app**:
    ```bash
    flutter run
    ```

## 🛠️ Technology Stack

- **Framework**: [Flutter](https://flutter.dev/)
- **State Management**: [GetX](https://pub.dev/packages/get)
- **Backend**: [Firebase](https://firebase.google.com/)
- **AI APIs**: [OpenRouter](https://openrouter.ai/), [Pollinations.ai](https://pollinations.ai/)
- **Animations**: [flutter_animate](https://pub.dev/packages/flutter_animate)

---
Developed with ❤️ by [Drrivann](https://github.com/Drrivannn)

