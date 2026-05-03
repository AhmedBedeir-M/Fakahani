# Fakahani

A Flutter grocery shopping app with a clean MVVM architecture.

---

## Screenshots

## 📱 App Screenshots

<p align="center">
  <img src="assets/screenshots/1.png" width="30%" />
  <img src="assets/screenshots/2.png" width="30%" />
  <img src="assets/screenshots/3.png" width="30%" />
</p>

<p align="center">
  <img src="assets/screenshots/4.png" width="30%" />
  <img src="assets/screenshots/5.png" width="30%" />
  <img src="assets/screenshots/6.png" width="30%" />
</p>
---

## Features

- **Splash screen** — branded intro that auto-navigates to the main app
- **Home** — auto-playing banner carousel, category slider, horizontal product list, and an animated basket bar that appears when items are added
- **Search** — live product search with empty state, no-results state, and a results grid
- **Bottom navigation** — animated custom nav bar with a top-indicator style (Home, Favourite, Search, Profile, Menu)
- **Basket bar** — shared across Home and Search, slides in/out with animation

---

## Architecture — MVVM

The project follows the **Model – View – ViewModel** pattern using Flutter's built-in `ChangeNotifier` and `ListenableBuilder`. No third-party state management package is required.

```
lib/
├── main.dart
├── splash_screen.dart
│
├── models/
│   └── models.dart            # ProductModel, CategoryModel
│
├── data/
│   └── app_data.dart          # Static data — products, categories, banners
│
├── viewmodels/
│   ├── main_viewmodel.dart    # Selected tab index
│   ├── home_viewmodel.dart    # Home basket state
│   └── search_viewmodel.dart  # Search query, results, basket state
│
├── views/
│   ├── main_screen.dart       # IndexedStack + bottom nav
│   ├── home_view.dart         # Home tab UI
│   └── search_view.dart       # Search tab UI
│
├── widgets/
│   ├── bottom_nav_bar.dart    # Custom animated bottom nav bar
│   ├── product_item.dart      # Product card widget
│   └── basket_bar.dart        # Animated basket summary bar
│
└── resoursces/
    └── app_color.dart         # App-wide color constants
```

### How it works

| Layer | Role |
|---|---|
| **Model** | Plain Dart data classes (`ProductModel`, `CategoryModel`). No logic. |
| **ViewModel** | Extends `ChangeNotifier`. Holds state and exposes methods. Calls `notifyListeners()` after mutations. |
| **View** | `StatefulWidget` that creates and owns its ViewModel. Wraps the UI in `ListenableBuilder` to rebuild on VM changes. |

---

## Tech Stack

| Package | Purpose |
|---|---|
| `flutter_svg` | SVG icon rendering |
| `carousel_slider` | Banner and category carousels |
| `google_fonts` | Custom typography |
| `cupertino_icons` | iOS-style icons |

---

## Getting Started

```bash
# Install dependencies
flutter pub get

# Run the app
flutter run
```

**Minimum requirements:** Flutter 3.7+ · Dart 3.0+

---

## Color Palette

| Token | Hex | Usage |
|---|---|---|
| `AppColor.primary` | `#0CA201` | Active nav, buttons, basket bar |
| `AppColor.categoryBar` | `#F6F6F6` | Category and product card backgrounds |
