# Minimal E-Commerce App

A clean Flutter student project that fetches products from the DummyJSON products API and displays them in a simple shopping interface.

## Features

- Welcome screen
- Home screen with product GridView
- Product API fetching with the `http` package
- Product detail screen
- Search by product title
- Category filtering
- Price and rating sorting
- In-memory favorites
- In-memory cart with quantity controls
- Loading, error, and empty states

## API

The app uses:

```text
https://dummyjson.com/products
```

## Flutter Version

Created with Flutter using Dart SDK constraint:

```yaml
sdk: ^3.11.1
```

You can check your installed Flutter version with:

```bash
flutter --version
```

## How To Run

1. Install Flutter and set up an Android emulator, iOS simulator, or connected device.
2. Install dependencies:

```bash
flutter pub get
```

3. Run the app:

```bash
flutter run
```

## Project Structure

```text
lib/
  main.dart
  models/
    cart_item.dart
    product.dart
  services/
    api_service.dart
  screens/
    cart_screen.dart
    favorites_screen.dart
    home_screen.dart
    main_navigation_screen.dart
    product_detail_screen.dart
    welcome_screen.dart
  widgets/
    category_filter_widget.dart
    empty_state_widget.dart
    error_state_widget.dart
    loading_state_widget.dart
    product_card.dart
    search_bar_widget.dart
    sort_dropdown_widget.dart
```
