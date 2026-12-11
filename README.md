# To-Do App (Flutter + Cloud Firestore)

A Flutter task app: add a task with a title, description, optional deadline and optional image, edit it, mark it done, and delete it. Tasks are stored in Cloud Firestore and the list streams straight from the database, so a change made on one device appears on the other without a refresh. The interface runs in English or Arabic and flips the whole layout to right-to-left when Arabic is selected.

## Screenshots

<!-- Replace this line with real screenshots and delete the paragraph below it. Example:
<p>
  <img src="screenshots/home.png" width="240" alt="Task list">
  <img src="screenshots/add-task.png" width="240" alt="Add task">
  <img src="screenshots/arabic.png" width="240" alt="Arabic, right to left">
</p>
-->

Screenshots go here: the task list, the add-task screen, task details, and the Arabic layout.

## Features

- Add, edit, complete and delete tasks. Deleting opens a confirmation sheet before anything is removed.
- Every task has a title, a description, an optional deadline chosen with a date picker, and an optional image picked from the device gallery.
- The list comes from a Firestore snapshot stream, ordered by creation date, newest first. No manual refresh, no local copy to fall out of sync.
- Loading and error states are held in one place: while the first snapshot is on its way the app shows a spinner, and a Firestore error is stored as a message instead of crashing the list.
- Two languages, English and Arabic, with right-to-left layout for Arabic. Strings sit in `lib/assets/translation/en.json` and `ar.json`, and the language button switches them live.
- Splash, sign-in, sign-up, forgot-password and profile screens.

## Tech stack

- Flutter and Dart (SDK `>=3.6.0 <4.0.0`)
- `firebase_core` ^4.14.0 and `cloud_firestore` ^6.9.0
- `image_picker` ^1.1.2
- State: `ChangeNotifier` with a `StreamSubscription`, in `lib/controllers/todo_controller.dart`. No state-management package.
- Localization: a string map in `lib/core/localization/translation_helper.dart` plus a `ValueNotifier<String>` for the selected language.

## Project structure

```
lib/
  main.dart                          Firebase init, then runApp
  app.dart                           MaterialApp, theme, RTL switch, wiring of service and controller
  controllers/todo_controller.dart   Task state: listen, add, update, toggle done, delete
  services/firestore_service.dart    All Firestore reads and writes for the todos collection
  models/todo_model.dart             Task model with toMap() and fromDocument()
  features/
    splash/  auth/  home/  profile/  todo/    screens and widgets, grouped by feature
  core/constants/                    colors, assets, locale keys
  core/localization/                 translations, language button, dropdown
  core/utils/date_helper.dart        deadline formatting
  assets/images/                     app images
  assets/translation/                en.json, ar.json
```

## Run it

1. Create a Firebase project and add an Android app to it.
2. Generate the Flutter config for that project:

   ```
   flutter pub get
   dart pub global activate flutterfire_cli
   flutterfire configure
   ```

   This rewrites `lib/firebase_options.dart` and adds your own `android/app/google-services.json`.
3. Create a Firestore database in the Firebase console.
4. Run:

   ```
   flutter run
   ```

The `firebase_options.dart` and `google-services.json` in this repo point at my own Firebase project. Run `flutterfire configure` with yours before you build.

## What is not built yet

- Sign-in, sign-up and forgot-password validate the form, but there is no auth backend behind them: `firebase_auth` is not a dependency, so a valid-looking form goes to the task list. There is one shared `todos` collection, not one per user.
- A picked image is stored as a local file path in Firestore, not uploaded to Firebase Storage. It renders on the phone that picked it and nowhere else.
- No tests yet.
