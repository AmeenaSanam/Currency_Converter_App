# Currency Rate Calculator

A beautiful, responsive, and animated mobile app for converting currencies, built with **Flutter**, **BLoC**, and **Firebase**. This app  email and password authenticated.


## Features

### 1. Authentication (Firebase)
- **Email/Password Login & Sign Up** via Firebase Authentication.
- Screens:
  - Splash: animated logo + brand transition.
  - Login/Register: validation, error messages, and micro-animations.
- Persist session: auto-navigate to Home if already signed in.


### 2. Currency Conversion
- **Home Screen**:
  - From & To currency pickers with searchable modal bottom sheet, flags, and codes.
  - Hero/shared-element animations from chips to picker header.
  - Amount input with live formatting and soft bounce on invalid input.
  - Convert button:
    - Press state animation → loading → result card reveal.
  - **Result Card Animations**:
    - Count-up animation for converted amount.
    - Swap currencies (↔) with rotation/flip animation.


## Architecture

- **State Management:** BLoC (`flutter_bloc`)    
- **Architecture:** Clean Architecture


## Git Repository

[GitHub Repository](https://github.com/AmeenaSanam/Currency_Converter_App)


## Screenshots

## Login Screen
![Login Screen](assets/screenshots/login.jpg)

## Register Screen
![Register Screen](assets/screenshots/register.jpg)

## Login Screen
![Login Screen](assets/screenshots/login.jpg)

## Home Screen
![Home Screen](assets/screenshots/home.jpg)
![Currency code selection](assets/screenshots/code_selection.jpg)
![Currency conversion result](assets/screenshots/conversion_result.jpg)
