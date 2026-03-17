# 💸 Expense Tracker — Flutter App

A beautiful, dark-themed personal expense & budget tracker. Ready to build into an APK.

## ✨ Features
- **Dashboard** — Monthly summary card, category pie chart, 6-month bar chart, recent transactions
- **Transactions** — Full list with search & category filter, swipe to edit/delete
- **Budget** — Set monthly overall + per-category budgets with visual progress bars
- **Add/Edit Expenses** — Amount, title, category chips, date picker, optional note
- **Persistence** — All data saved locally via `shared_preferences`
- **Indian Rupee (₹)** — Currency formatted for Indian users (K/L shorthand)

## 🚀 Build Instructions

### Prerequisites
1. Install [Flutter SDK](https://flutter.dev/docs/get-started/install) (v3.0+)
2. Install Android Studio + Android SDK
3. Set up an Android emulator or connect a real Android device

### Steps

```bash
# 1. Navigate into the project folder
cd expense_tracker

# 2. Get dependencies
flutter pub get

# 3. Run on connected device / emulator
flutter run

# 4. Build release APK
flutter build apk --release

# APK will be at:
# build/app/outputs/flutter-apk/app-release.apk
```

### Install APK on Android Device
```bash
# Via ADB (USB debugging enabled)
adb install build/app/outputs/flutter-apk/app-release.apk

# Or transfer the APK file directly to the phone and open it
```

## 📁 Project Structure
```
lib/
├── main.dart                  # Entry point + navigation shell
├── models/
│   ├── expense.dart           # Expense model + category enum
│   └── budget.dart            # Budget model
├── providers/
│   └── expense_provider.dart  # State management (ChangeNotifier)
├── screens/
│   ├── home_screen.dart       # Dashboard
│   ├── transactions_screen.dart
│   ├── budget_screen.dart
│   └── add_expense_screen.dart
├── widgets/
│   ├── summary_card.dart
│   ├── category_pie_chart.dart
│   ├── monthly_bar_chart.dart
│   └── recent_expenses_list.dart
└── utils/
    └── theme.dart             # Dark theme + currency formatter
```

## 📦 Dependencies
| Package | Purpose |
|---|---|
| `provider` | State management |
| `shared_preferences` | Local persistence |
| `fl_chart` | Pie & bar charts |
| `intl` | Date formatting |
| `uuid` | Unique expense IDs |
| `google_fonts` | DM Sans font |
| `flutter_slidable` | Swipe to edit/delete |
| `animated_bottom_navigation_bar` | Bottom nav with FAB notch |

## 🎨 Design
- **Theme**: Dark navy (#0F172A) with emerald accent (#6EE7B7)
- **Font**: DM Sans (Google Fonts)
- **Charts**: fl_chart (interactive pie + bar)
