# Todo List App

A simple and clean Flutter application for managing daily tasks.  
The app allows users to add tasks, mark them as completed, delete individual tasks, and delete all tasks.  
Tasks are stored locally using SQLite, so the data remains saved even after closing the app.

---

## Features

- Add new tasks
- Mark tasks as completed or not completed
- Delete a single task
- Delete all tasks
- Display task completion counter
- Store tasks locally using SQLite
- Simple and user-friendly interface

---

## Technologies Used

- Flutter
- Dart
- SQLite
- sqflite package
- path package

---

## Project Structure

```text
lib/
│
├── main.dart
│
├── database/
│   └── database_helper.dart
│
└── widgets/
    ├── counter.dart
    └── todo-card.dart
