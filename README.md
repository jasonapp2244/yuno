# yuno

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.


lib/
│
├── core/
│   ├── constants/
│   │   ├── app_colors.dart
│   │   ├── app_strings.dart
│   │   └── app_assets.dart
│   │
│   ├── utils/
│   │   ├── validators.dart
│   │   ├── helpers.dart
│   │   └── extensions.dart
│   │
│   ├── services/
│   │   ├── navigation_service.dart
│   │   └── dialog_service.dart
│   │
│   └── routes/
│       └── app_routes.dart
│
├── data/
│   ├── models/
│   │   └── user_model.dart
│   │
│   ├── repositories/
│   │   └── auth_repository.dart
│   │
│   └── sources/
│       └── firebase/
│           ├── auth_firebase_service.dart
│           └── firestore_service.dart
│
├── view/
│   ├── auth/
│   │   ├── login_view.dart
│   │   └── signup_view.dart
│   │
│   └── home/
│       └── home_view.dart
│
├── viewmodel/
│   ├── auth_viewmodel.dart
│   └── home_viewmodel.dart
│
├── providers/
│   └── provider_setup.dart
│
├── firebase/
│   └── firebase_options.dart
│
├── app.dart
└── main.dart
