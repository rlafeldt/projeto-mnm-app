# Projeto Mãos na Massa

A Flutter mobile app for the **Mãos na Massa** community — managing events, trips, blog content, and member attendance.

## Features

- **Authentication** — Email/password login, signup, and password recovery via Firebase Auth
- **Events & Trips** — Browse and manage community events and trips
- **Blog** — View blog content and embedded web pages
- **Calendar** — Event scheduling and date tracking
- **Admin Dashboard** — User database management, event/trip administration, and Google Sheets data export
- **Role-based Access** — Separate views for regular members and admins

## Tech Stack

- **Flutter** with Material Design 3
- **Firebase** — Auth, Firestore, Storage, Messaging, Cloud Functions
- **State Management** — GetX & Riverpod
- **Google Sheets** integration for data export
- **UI** — Google Fonts (Lato), Google Nav Bar, Carousel Slider

## Getting Started

### Prerequisites

- Flutter SDK >= 3.1.2
- Firebase project configured with `google-services.json` (Android) and `GoogleService-Info.plist` (iOS)

### Setup

1. Clone the repository
2. Create `lib/services/secret_credentials.dart` with your Google Sheets service account credentials:
   ```dart
   const gSheetsCredentials = r'''
   {
     "type": "service_account",
     ...
   }
   ''';
   ```
3. Create a `.env` file in the project root with your configuration
4. Run `flutter pub get`
5. Run the app with `flutter run`
