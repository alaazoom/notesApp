# Notes

A notes app where every user signs in with Google and gets their own notes, stored in Firestore and updated live.

![Notes app screens](mo4.jpg)

## Features

- Google sign in and sign out
- A note holds a title, a body, a date and a colour card image
- Notes are stored per user in Firestore and filtered by the signed-in email
- The list updates live through a Firestore stream, so a new note appears without a refresh
- Add, edit and delete a note, with confirmation dialogs
- Empty state screen when the user has no notes yet

## How it is built

    lib/
    ├── main.dart
    ├── IntroScreen.dart    # intro and Google sign in
    ├── NotesScreen.dart    # the notes grid, reading a Firestore stream
    ├── addNote.dart        # add a note
    ├── editNote.dart       # edit a note
    ├── myText.dart         # shared text widget
    └── firebase_options.dart

## Stack

Flutter, Dart, Firebase Auth with Google sign in, Cloud Firestore, `flutter_screenutil`, `awesome_dialog`.

## Running it

    git clone https://github.com/alaazoom/notesApp.git
    cd notesApp
    flutter pub get
    flutter run

The Firebase configuration is included so the app runs as published. For your own copy, create a Firebase project, enable Google sign in and Firestore, then replace `firebase_options.dart` and `google-services.json`.
