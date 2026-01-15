# chat_flutter

## Features

- User login using Frappe session authentication

- User signup via custom backend API

- Chat list with pull-to-refresh

- One-on-one chat creation

- Near real-time messaging using polling

- Message send and receive

- Logout support

- Clean, native Flutter UI

## Backend Integration

The app communicates with the following Frappe APIs:

- login

- logout

- signup

- get_me

- get_my_chats

- create_chat

- get_chat_messages

- send_message

Authentication is session-based and maintained using HTTP cookies.

## Project structure

```
lib/
 ├── main.dart
 ├── services/
 │    ├── api_client.dart
 │    ├── auth_service.dart
 │    └── chat_service.dart
 ├── screens/
 │    ├── login_screen.dart
 │    ├── signup_screen.dart
 │    ├── chat_list_screen.dart
 │    └── chat_screen.dart
 └── models/
      ├── chat.dart
      └── message.dart
```

## Running App(Development)

### Prerequisite
- Flutter SDK installed

- Android Emulator or iOS Simulator

- Frappe backend running locally

The app connects to the Frappe dev server using:
```
http://10.0.2.2:8000
```


### Start the app

```
flutter pub get
flutter run
```


