# 🐾 PetCare — Modern Pet Care & Health Tracker App

**PetCare** is a modern, responsive, and feature-rich Flutter application designed for pet owners to manage their pets' profiles, track vaccination statuses, schedule vet checkups, and monitor health metrics.

Built following a clean **Feature-First Architecture** powered by **GetX** for high-performance reactive state management, dependency injection, and named navigation.

---

## ✨ Features

- 🐶 **Pet Dashboard & Discovery**: Browse, search by name or breed, and filter pets by categories (*Dogs, Cats, Birds*).
- 📋 **Detailed Pet Profiles**: Comprehensive health profiles showing age, weight, breed, species, and last checkup dates.
- 💉 **Vaccination & Health Status**: Interactive tracking toggle for vaccination records with visual status indicators.
- 🔐 **Authentication Module**: Clean sign-in interface with reactive form validation and password visibility toggles.
- 🎨 **Modern Aesthetics**: Built with **Material 3**, custom curated Teal & Warm Coral color palette, dynamic lighting, and **Google Fonts (Poppins)**.

---

## 🏗️ Architecture & Project Structure

The project follows a scalable **Feature-First File Structure** using **GetX**:

```
lib/
├── main.dart                          # App entry point (GetMaterialApp & Get.putAsync)
└── app/
    ├── core/                          # Global Utilities, Themes, & Constants
    │   ├── theme/
    │   │   └── app_theme.dart         # Material 3 & Google Fonts configuration
    │   └── values/
    │       ├── app_colors.dart        # Primary Teal, Secondary Coral, Surface colors
    │       └── app_strings.dart       # Text strings & localization constants
    ├── data/                          # Data Layer
    │   ├── models/
    │   │   └── pet_model.dart         # Pet entity & JSON serialization
    │   ├── providers/
    │   │   └── pet_provider.dart      # Data provider / API interface
    │   └── services/
    │       └── storage_service.dart   # GetxService for persistent state
    ├── modules/                       # Feature Modules (Views, Controllers, Bindings)
    │   ├── home/                      # Pet Dashboard Feature
    │   │   ├── bindings/
    │   │   │   └── home_binding.dart
    │   │   ├── controllers/
    │   │   │   └── home_controller.dart
    │   │   └── views/
    │   │       └── home_view.dart
    │   ├── login/                     # Authentication Feature
    │   │   ├── bindings/
    │   │   │   └── login_binding.dart
    │   │   ├── controllers/
    │   │   │   └── login_controller.dart
    │   │   └── views/
    │   │       └── login_view.dart
    │   └── pet_details/               # Pet Health Profile Feature
    │       ├── bindings/
    │       │   └── pet_details_binding.dart
    │       ├── controllers/
    │       │   └── pet_details_controller.dart
    │       └── views/
    │           └── pet_details_view.dart
    └── routes/                        # Navigation System
        ├── app_pages.dart             # GetPage definitions mapping routes -> views -> bindings
        └── app_routes.dart            # Route constants (home, login, petDetails)
```

---

## 🛠️ Tech Stack & Dependencies

| Tool / Package | Description |
| :--- | :--- |
| **Flutter SDK** | `^3.11.0` / Material 3 |
| **Dart** | `^3.11.0` |
| **[GetX](https://pub.dev/packages/get)** `^4.6.6` | State Management (`Rx`), Dependency Injection (`Bindings`), Navigation (`GetPage`) |
| **[Google Fonts](https://pub.dev/packages/google_fonts)** `^6.2.1` | Typography (`Poppins`) |

---

## 🚀 Getting Started

### Prerequisites

Ensure you have Flutter installed on your system:
```bash
flutter --version
```

### Installation

1. **Clone the Repository**:
   ```bash
   git clone https://github.com/AnharMoahmmed/pet_care_app.git
   cd pet_care
   ```

2. **Install Dependencies**:
   ```bash
   flutter pub get
   ```

3. **Run the Application**:
   ```bash
   flutter run
   ```

4. **Run Code Analysis**:
   ```bash
   flutter analyze
   ```
