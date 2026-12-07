<div align="center">

# Eventaly

**Discover, organize and share the details of your events, in Arabic or English.**

![Flutter](https://img.shields.io/badge/Flutter-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-%5E3.7.0-0175C2?logo=dart&logoColor=white)
![Firebase](https://img.shields.io/badge/Firebase-DD2C00?logo=firebase&logoColor=white)

[Features](#features) • [Screenshots](#screenshots) • [Getting started](#getting-started) • [Project layout](#project-layout)

</div>

---

## About

Eventaly is a Flutter app for discovering and organizing events. Browse by category, see locations on a map, save favorites and manage events. Firebase Authentication handles accounts and Cloud Firestore stores the data.

## Features

| | Feature | What you can do |
| :---: | --- | --- |
| 🔎 | **Discovery** | Browse event cards, search and filter by category |
| 📝 | **Event management** | Create, edit and delete events with a title, description, date, time, category and address |
| 🗺️ | **Maps** | View event locations and pick a location for a new event |
| ❤️ | **Favorites** | Save events to a favorites list |
| 🔐 | **Accounts** | Sign in with email and password or Google, and reset your password |
| 🌍 | **Personalization** | Switch between Arabic and English, and light and dark themes |
| 👋 | **Onboarding** | Get started with a three-page introduction |

## Screenshots

### Onboarding

<table>
  <tr>
    <td align="center" valign="top"><img src="photos/photo_18_2026-07-11_22-36-35.jpg" alt="Onboarding introduction page" width="190"><br><sub><b>Introduction</b></sub></td>
    <td align="center" valign="top"><img src="photos/photo_19_2026-07-11_22-36-35.jpg" alt="Onboarding page about connecting through events" width="190"><br><sub><b>Connect through events</b></sub></td>
    <td align="center" valign="top"><img src="photos/photo_20_2026-07-11_22-36-35.jpg" alt="Light onboarding preferences page" width="190"><br><sub><b>Preferences, light</b></sub></td>
    <td align="center" valign="top"><img src="photos/photo_17_2026-07-11_22-36-35.jpg" alt="Dark onboarding preferences page" width="190"><br><sub><b>Preferences, dark</b></sub></td>
  </tr>
</table>

### Sign in and sign up

<table>
  <tr>
    <td align="center" valign="top"><img src="photos/Screenshot_2026_07_11_22_20_45_02_99c04817c0de5652397fc8b56c3b3817.jpg" alt="Sign-up form" width="190"><br><sub><b>Sign up</b></sub></td>
    <td align="center" valign="top"><img src="photos/photo_14_2026-07-11_22-36-35.jpg" alt="Arabic sign-up screen" width="190"><br><sub><b>Sign up in Arabic</b></sub></td>
    <td align="center" valign="top"><img src="photos/Screenshot_2026_07_11_22_24_25_28_99c04817c0de5652397fc8b56c3b3817.jpg" alt="Google account chooser" width="190"><br><sub><b>Google sign-in</b></sub></td>
    <td align="center" valign="top"><img src="photos/Screenshot_2026_07_11_22_25_06_88_99c04817c0de5652397fc8b56c3b3817.jpg" alt="Forgot password form" width="190"><br><sub><b>Password reset</b></sub></td>
  </tr>
</table>

### Discover events

<table>
  <tr>
    <td align="center" valign="top"><img src="photos/photo_1_2026-07-11_22-36-35.jpg" alt="Home feed with category filters and event cards" width="190"><br><sub><b>Home, light</b></sub></td>
    <td align="center" valign="top"><img src="photos/photo_4_2026-07-11_22-36-35.jpg" alt="Dark home feed with category filters" width="190"><br><sub><b>Home, dark</b></sub></td>
    <td align="center" valign="top"><img src="photos/Screenshot_2026_07_11_22_23_46_93_99c04817c0de5652397fc8b56c3b3817.jpg" alt="Event search screen" width="190"><br><sub><b>Search</b></sub></td>
    <td align="center" valign="top"><img src="photos/Screenshot_2026_07_11_22_23_51_41_99c04817c0de5652397fc8b56c3b3817.jpg" alt="Event details screen" width="190"><br><sub><b>Event details</b></sub></td>
  </tr>
</table>

### Create and edit events

<table>
  <tr>
    <td align="center" valign="top"><img src="photos/photo_2_2026-07-11_22-36-35.jpg" alt="Sports event creation form" width="190"><br><sub><b>New event</b></sub></td>
    <td align="center" valign="top"><img src="photos/photo_12_2026-07-11_22-36-35.jpg" alt="Dark-theme sports event form" width="190"><br><sub><b>New event, dark</b></sub></td>
    <td align="center" valign="top"><img src="photos/photo_13_2026-07-11_22-36-35.jpg" alt="Arabic event creation form" width="190"><br><sub><b>New event in Arabic</b></sub></td>
    <td align="center" valign="top"><img src="photos/Screenshot_2026_07_11_22_23_54_37_99c04817c0de5652397fc8b56c3b3817.jpg" alt="Edit event screen" width="190"><br><sub><b>Edit event</b></sub></td>
  </tr>
</table>

### Date, time and location

<table>
  <tr>
    <td align="center" valign="top"><img src="photos/photo_8_2026-07-11_22-36-35.jpg" alt="Calendar date picker" width="190"><br><sub><b>Date picker</b></sub></td>
    <td align="center" valign="top"><img src="photos/photo_10_2026-07-11_22-36-35.jpg" alt="Date and time picker for an event" width="190"><br><sub><b>Date and time</b></sub></td>
    <td align="center" valign="top"><img src="photos/photo_3_2026-07-11_22-36-35.jpg" alt="Map with an event preview card" width="190"><br><sub><b>Events on the map</b></sub></td>
    <td align="center" valign="top"><img src="photos/photo_7_2026-07-11_22-36-35.jpg" alt="Selected map location ready for confirmation" width="190"><br><sub><b>Confirm location</b></sub></td>
  </tr>
</table>

<details>
<summary><b>More screenshots (20)</b>: other themes, loading states and keyboard views</summary>
<br>

<table>
  <tr>
    <td align="center" valign="top"><img src="photos/photo_11_2026-07-11_22-36-35.jpg" alt="Successful Google sign-in confirmation" width="190"><br><sub>Successful Google sign-in confirmation</sub></td>
    <td align="center" valign="top"><img src="photos/photo_15_2026-07-11_22-36-35.jpg" alt="Sign-in loading state" width="190"><br><sub>Sign-in loading state</sub></td>
    <td align="center" valign="top"><img src="photos/photo_16_2026-07-11_22-36-35.jpg" alt="Sign-in form with keyboard open" width="190"><br><sub>Sign-in form with keyboard open</sub></td>
    <td align="center" valign="top"><img src="photos/photo_5_2026-07-11_22-36-35.jpg" alt="Map screen before a location is selected" width="190"><br><sub>Map screen before a location is selected</sub></td>
  </tr>
  <tr>
    <td align="center" valign="top"><img src="photos/photo_6_2026-07-11_22-36-35.jpg" alt="Map with a selected event location" width="190"><br><sub>Map with a selected event location</sub></td>
    <td align="center" valign="top"><img src="photos/photo_9_2026-07-11_22-36-35.jpg" alt="Event details form with keyboard open" width="190"><br><sub>Event details form with keyboard open</sub></td>
    <td align="center" valign="top"><img src="photos/Screenshot_2026_07_11_22_19_51_00_99c04817c0de5652397fc8b56c3b3817.jpg" alt="Light onboarding preferences page" width="190"><br><sub>Light onboarding preferences page</sub></td>
    <td align="center" valign="top"><img src="photos/Screenshot_2026_07_11_22_19_58_78_99c04817c0de5652397fc8b56c3b3817.jpg" alt="Dark onboarding preferences" width="190"><br><sub>Dark onboarding preferences</sub></td>
  </tr>
  <tr>
    <td align="center" valign="top"><img src="photos/Screenshot_2026_07_11_22_20_07_26_99c04817c0de5652397fc8b56c3b3817.jpg" alt="Dark onboarding introduction" width="190"><br><sub>Dark onboarding introduction</sub></td>
    <td align="center" valign="top"><img src="photos/Screenshot_2026_07_11_22_20_13_37_99c04817c0de5652397fc8b56c3b3817.jpg" alt="Dark onboarding event discovery page" width="190"><br><sub>Dark onboarding event discovery page</sub></td>
    <td align="center" valign="top"><img src="photos/Screenshot_2026_07_11_22_20_19_47_99c04817c0de5652397fc8b56c3b3817.jpg" alt="Dark onboarding social connections page" width="190"><br><sub>Dark onboarding social connections page</sub></td>
    <td align="center" valign="top"><img src="photos/Screenshot_2026_07_11_22_20_55_12_99c04817c0de5652397fc8b56c3b3817.jpg" alt="Sign-up loading state" width="190"><br><sub>Sign-up loading state</sub></td>
  </tr>
  <tr>
    <td align="center" valign="top"><img src="photos/Screenshot_2026_07_11_22_21_10_78_99c04817c0de5652397fc8b56c3b3817.jpg" alt="Successful sign-in dialog" width="190"><br><sub>Successful sign-in dialog</sub></td>
    <td align="center" valign="top"><img src="photos/Screenshot_2026_07_11_22_21_17_83_99c04817c0de5652397fc8b56c3b3817.jpg" alt="Arabic event creation form" width="190"><br><sub>Arabic event creation form</sub></td>
    <td align="center" valign="top"><img src="photos/Screenshot_2026_07_11_22_21_20_93_99c04817c0de5652397fc8b56c3b3817.jpg" alt="Arabic event form with keyboard open" width="190"><br><sub>Arabic event form with keyboard open</sub></td>
    <td align="center" valign="top"><img src="photos/Screenshot_2026_07_11_22_21_48_83_99c04817c0de5652397fc8b56c3b3817.jpg" alt="Sports event form in dark theme" width="190"><br><sub>Sports event form in dark theme</sub></td>
  </tr>
  <tr>
    <td align="center" valign="top"><img src="photos/Screenshot_2026_07_11_22_23_17_04_99c04817c0de5652397fc8b56c3b3817.jpg" alt="Sports event form in light theme" width="190"><br><sub>Sports event form in light theme</sub></td>
    <td align="center" valign="top"><img src="photos/Screenshot_2026_07_11_22_23_39_21_99c04817c0de5652397fc8b56c3b3817.jpg" alt="Home event feed" width="190"><br><sub>Home event feed</sub></td>
    <td align="center" valign="top"><img src="photos/Screenshot_2026_07_11_22_23_41_00_99c04817c0de5652397fc8b56c3b3817.jpg" alt="Home event feed in another scroll state" width="190"><br><sub>Home event feed in another scroll state</sub></td>
    <td align="center" valign="top"><img src="photos/Screenshot_2026_07_11_22_24_56_01_99c04817c0de5652397fc8b56c3b3817.jpg" alt="Home event feed" width="190"><br><sub>Home event feed</sub></td>
  </tr>
</table>

</details>

## Built with

| Area | Technology |
| --- | --- |
| Framework | Flutter and Dart (`^3.7.0`) |
| Backend | Firebase Authentication, Cloud Firestore |
| State management | Provider |
| Maps and location | Google Maps, Location and Geocoding packages |
| Localization | Flutter localization (`lib/l10n`) |

## Getting started

### Requirements

- Flutter SDK with Dart 3.7 or newer
- A Firebase project with Authentication and Cloud Firestore enabled
- A Google Maps API key for the platforms where maps will be used

### Setup

> [!IMPORTANT]
> The app will not build until you configure Firebase (step 2), because `lib/firebase_options.dart` is not included.

1. Clone the repository and get the dependencies:

   ```sh
   git clone <repository-url> eventaly
   cd eventaly
   flutter pub get
   ```

2. Connect the app to your Firebase project. Install the FlutterFire CLI if needed, then run:

   ```sh
   dart pub global activate flutterfire_cli
   flutterfire configure
   ```

   This project imports `lib/firebase_options.dart` from `lib/main.dart`; that generated file is not present in this checkout. Configure Firebase for your target platforms before building. Enable Email/Password and Google sign-in providers in Firebase Authentication, and set up Cloud Firestore.

3. Set a valid, appropriately restricted Google Maps API key for Android in `android/app/src/main/AndroidManifest.xml`. Configure the corresponding Maps SDK credentials for any other target platform you use.

4. Start the app on a configured device or emulator:

   ```sh
   flutter run
   ```

## Project layout

```text
lib/
  config/                 Theme configuration
  core/                   Shared resources, extensions, routes, and widgets
  data/                   Event and user models, Firebase services
  l10n/                   English and Arabic localization resources
  presentation/           Onboarding, authentication, event, and tab screens
  providers/               App preferences and selected-location state
assets/
  icons/                  App icons and category icons
  images/                 Logos, onboarding art, and category images
photos/                   App screenshots used in this README
```

## Localization

English and Arabic translations are stored in `lib/l10n/app_en.arb` and `lib/l10n/app_ar.arb`. Localization generation is configured in `l10n.yaml`.