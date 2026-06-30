# SportShop E-Commerce Application

A professional and scalable mobile e-commerce application specializing in sports equipment and apparel. This project is built using the **Flutter** framework and **Dart** language, strictly following a clean, feature-first architectural pattern to ensure modularity, reusability, and efficient team collaboration.

## 🛠️ Tech Stack & Concepts
* **Framework:** Flutter 3.x
* **Language:** Dart
* **Architecture:** Feature-First / Layered UI Pattern
* **Version Control:** Git (Feature-Branch Workflow)

## 📁 Project Structure
```text
lib/
├── core/
│   └── theme/
│       └── AppColors.dart        # Global design system & unified color palette
├── features/
│   ├── Auth/
│   │   └── screens/
│   │       ├── LoginScreen.dart   # Classic split-UI Sign In screen
│   │       └── SignupScreen.dart  # Form-driven Registration screen
│   ├── home/
│   │   └── screens/
│   │       └── HomeScreen.dart    # Main dashboard with grid products & categories
│   ├── shop/
│   │   └── screens/
│   │       └── ShopScreen.dart    # Vertical product catalog listing
│   └── main_navigation/
│       └── screens/
│           └── MainNavigationScreen.dart # Navigation orchestrator utilizing PageView
└── widgets/
    ├── AppButtonAuth.dart         # Global custom primary button component
    ├── App_text_filed.dart        # Automated smart text input field component
    └── CustomCheckboxWidget.dart  # Custom stateful checkbox for Terms & Conditions
    └── CustomCheckboxWidget.dart  # Custom stateful checkbox for Terms & Conditions