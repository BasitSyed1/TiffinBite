# Tiffin Bite

A Flutter food-ordering app with a customer storefront and an admin dashboard, backed by Firebase (Auth, Firestore, Realtime Database, Storage).

## Features

**Customer**
- Email/password sign-up and login (Firebase Auth)
- Browse menu by category (Our Menu, Fast Food, Rice, Breakfast, Veg, Non-Veg)
- Search across all foods
- Add to cart, adjust quantity, place order (Cash on Delivery)
- Order confirmation forwarded to admin via WhatsApp deeplink
- Order history with live status updates
- Delivery location selector

**Admin**
- Separate admin login
- Add menu items (image, name, description, price, category) with Firebase Storage uploads
- Live orders feed with Delivered / Cancelled actions

## Tech Stack

- **Flutter** (Material 3) with `flutter_screenutil` for responsive sizing
- **Firebase**: Auth, Cloud Firestore, Realtime Database, Storage
- **State management**: `provider`
- **Navigation**: named routes via `AppRoutes`

## Project Structure

```
lib/
├── main.dart                         # Bootstrap: Firebase init + runApp
├── app/
│   ├── app.dart                      # Root MaterialApp
│   ├── routes/app_routes.dart        # Named-route definitions
│   └── theme/app_theme.dart          # ThemeData + brand colors
├── core/
│   └── constants/app_constants.dart  # Cross-cutting constants
├── data/
│   ├── models/                       # Plain DTOs (CartItem, CatalogModel)
│   ├── providers/                    # ChangeNotifier state holders
│   └── services/                     # Firebase data sources
├── features/                         # One folder per feature
│   ├── admin/                        # Admin login, dashboard, add-food, orders
│   ├── auth/                         # Login, signup
│   ├── cart/                         # Cart screen
│   ├── home/                         # Splash, bottom nav, home
│   ├── menu/                         # Categories, details
│   ├── orders/                       # Order history
│   └── profile/                      # Profile, terms
└── shared/
    └── widgets/                      # Reusable widgets across features
```

## Getting Started

### Prerequisites
- Flutter SDK >= 3.4.3
- A configured Firebase project with Auth, Firestore, Realtime Database and Storage enabled

### Setup
```bash
flutter pub get
flutter run
```

The Firebase options are currently inlined in `lib/main.dart`. For production, move them out using the [FlutterFire CLI](https://firebase.google.com/docs/flutter/setup):
```bash
flutterfire configure
```
and replace the inline `FirebaseOptions` with the generated `DefaultFirebaseOptions.currentPlatform`.

### Useful commands
```bash
flutter analyze        # Static analysis
flutter test           # Run tests
flutter build apk      # Build Android release
flutter build ios      # Build iOS release
```

## License

Private project — all rights reserved.
