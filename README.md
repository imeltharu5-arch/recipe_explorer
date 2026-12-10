# Recipe Explorer

A Flutter mobile application that helps users discover, search, and save food recipes using TheMealDB API.

## Student Information

- **Name:** Tharu Imel
- **Student ID:** 2024591093
- **Course:** Mobile App Design
- **App Name:** Recipe Explorer

## Features

- **Home Screen:** Browse food categories with images.
- **Category Recipes:** Select a category to view its recipes.
- **Recipe Details:** View recipe images, names, categories, areas, ingredients, measurements, and cooking instructions.
- **Search:** Search for recipes by name.
- **Favorites:** Save and remove favorite recipes.
- **Data Persistence:** Favorites remain saved after restarting the app.
- **Random Recipe:** Discover a random recipe.
- **About Me:** View student information and profile photo.
- **Pull to Refresh:** Reload food categories.
- **Bottom Navigation:** Navigate between Home, Search, and Favorites.
- **Error Handling:** Loading indicators, error messages, retry buttons, and no-results messages.

## Technologies Used

- Flutter
- Dart
- TheMealDB API
- HTTP package
- Shared Preferences
- Android Studio Emulator
- Visual Studio Code
- Git and GitHub

## API

This project uses [TheMealDB API](https://www.themealdb.com/api.php) to retrieve recipe information.

**API base URL:**

`https://www.themealdb.com/api/json/v1/1`

## Project Structure

```text
lib/
├── main.dart
├── models/
│   ├── category.dart
│   └── meal.dart
├── screens/
│   ├── home_screen.dart
│   ├── meal_list_screen.dart
│   ├── meal_detail_screen.dart
│   ├── search_screen.dart
│   ├── favorites_screen.dart
│   └── about_screen.dart
└── services/
    ├── meal_api.dart
    └── favorites_storage.dart

assets/
└── profile.jpg

test/
├── widget_test.dart
└── meal_test.dart

screenshots/
├── Homepage.png
├── recipe1.png
├── recipe2.png
└── favorites.png
```

## Requirements

- Flutter SDK 3.50.x
- Dart SDK 3.14.x
- Android Studio or VS Code
- Android emulator or physical Android device
- Internet connection

## How to Run

1. Clone the repository:

```bash
git clone https://github.com/imeltharu5-arch/recipe_explorer.git
```

2. Open the project folder:

```bash
cd recipe_explorer
```

3. Install dependencies:

```bash
flutter pub get
```

4. Run the application:

```bash
flutter run
```

## Screenshots

### 1. Home Screen

<img src="screenshots/Homepage.png" alt="Recipe Explorer Home Screen" width="100%">

### 2. Recipe Details

<img src="screenshots/recipe1.png" alt="Recipe Details Screen" width="100%">

### 3. More Recipe Details

<img src="screenshots/recipe2.png" alt="More Recipe Details" width="100%">

### 4. Favorites Screen

<img src="screenshots/favorites.png" alt="Favorites Screen" width="100%">

## Testing

- Tested recipe category navigation.
- Tested random recipe discovery.
- Tested recipe search.
- Tested adding and removing favorites.
- Tested favorites persistence after restarting the app.
- Tested no-results search handling.
- Tested the About Me screen.
- Tested pull-to-refresh.
- Widget test for the Recipe Explorer home screen.
- Meal model tests for recipe information and missing fields.

## Bonus Features

- Random Recipe
- Pull-to-Refresh
- Personalized About Me screen
- Custom application theme

## GitHub Repository

[Recipe Explorer on GitHub](https://github.com/imeltharu5-arch/recipe_explorer)

---

**Recipe Explorer — Discover recipes and enjoy cooking!**