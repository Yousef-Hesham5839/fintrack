# 💰 FinTrack — Personal Budget & Expense Tracker

<p align="center">
  <img src="assets/icons/app_icon.png" width="120" height="120" style="border-radius: 24px;" alt="FinTrack Icon" />
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white" alt="Flutter" />
  <img src="https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white" alt="Dart" />
  <img src="https://img.shields.io/badge/Riverpod_2.0-00A8E8?style=for-the-badge&logo=flutter&logoColor=white" alt="Riverpod" />
  <img src="https://img.shields.io/badge/SQLite-003B57?style=for-the-badge&logo=sqlite&logoColor=white" alt="SQLite" />
  <img src="https://img.shields.io/badge/fl__chart-00BFA5?style=for-the-badge&logo=chartdotjs&logoColor=white" alt="fl_chart" />
  <img src="https://img.shields.io/badge/Biometrics-10B981?style=for-the-badge&logo=android&logoColor=white" alt="Biometrics" />
</p>

A sleek, offline-first **Personal Finance & Expense Tracking application** built with **Flutter**, **Riverpod 2.0 (`AsyncNotifier`)**, and **SQLite**. Features biometric authentication lock, interactive spending analytics charts, monthly budget limits with overspend alerts, and one-tap PDF monthly statement exports.

---

## ✨ Key Features

- 🔐 **Biometric Lock Screen**: Secures app entry with native Fingerprint / Face ID (`local_auth`).
- 💳 **Income & Expense Tracking**: Add transactions by category with automatic balance calculation and swipe-to-delete gestures.
- 📊 **Interactive Analytics**: Visual Pie Chart (`fl_chart`) breaking down expenses by category and percentage.
- 🎯 **Monthly Budgets**: Track spending limits per category with progress bars and visual overspend alerts.
- 📄 **PDF Statement Export**: Generate, preview, print, or share monthly financial statements as formatted PDF documents.
- 🌙 **Dark Fintech UI**: Modern Material 3 dark slate & emerald teal design.

---

## 🏛️ Architecture Overview

```
lib/
├── core/
│   ├── database/              # SQLite DatabaseHelper (transactions & budgets tables)
│   └── theme/                 # Dark Fintech AppTheme
├── features/
│   ├── auth/                  # Biometric lock screen (local_auth)
│   ├── transactions/          # Riverpod AsyncNotifier, Home & Add sheet
│   ├── analytics/             # Interactive fl_chart Pie Chart & breakdown
│   ├── budgets/               # Monthly limits & overspend progress bars
│   └── export/                # PDF monthly statement generator
└── main.dart                  # ProviderScope entry point
```

---

## 🚀 Getting Started

```bash
git clone https://github.com/Yousef-Hesham5839/fintrack.git
cd fintrack
flutter pub get
flutter run
```

---

## 👨‍💻 Author

**Yousef Hesham**  
- **GitHub**: [@Yousef-Hesham5839](https://github.com/Yousef-Hesham5839)



---

## 📸 Application Showcase

| Biometric Lock | Home Dashboard | Add Income | Income Added | Add Expense |
|:---:|:---:|:---:|:---:|:---:|
| <img src="screenshots/1.png" width="180" /> | <img src="screenshots/2.png" width="180" /> | <img src="screenshots/3.png" width="180" /> | <img src="screenshots/4.png" width="180" /> | <img src="screenshots/5.png" width="180" /> |

| Expense Added | Transactions Added | Analytics Pie Chart | Monthly Budgets | PDF Statement Export |
|:---:|:---:|:---:|:---:|:---:|
| <img src="screenshots/6.png" width="180" /> | <img src="screenshots/7.png" width="180" /> | <img src="screenshots/8.png" width="180" /> | <img src="screenshots/9.png" width="180" /> | <img src="screenshots/10.png" width="180" /> |