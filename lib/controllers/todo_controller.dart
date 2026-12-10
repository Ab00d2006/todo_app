import 'dart:async';

import 'package:flutter/material.dart';

import '../models/todo_model.dart';
import '../services/firestore_service.dart';

class TodoController extends ChangeNotifier {
  final FirestoreService firestoreService;

  TodoController({
    required this.firestoreService,
  }) {
    _listenToTodos();
  }

  final List<TodoModel> _todos = [];

  StreamSubscription<List<TodoModel>>? _todoSubscription;

  bool isLoading = true;
  bool isSaving = false;
  String? errorMessage;

  List<TodoModel> get todos => List.unmodifiable(_todos);

  void _listenToTodos() {
    _todoSubscription = firestoreService.watchTodos().listen(
      (newTodos) {
        _todos
          ..clear()
          ..addAll(newTodos);

        isLoading = false;
        errorMessage = null;

        notifyListeners();
      },
      onError: (error) {
        isLoading = false;
        errorMessage = error.toString();

        notifyListeners();
      },
    );
  }

  Future<bool> addTodo({
    required String title,
    required String description,
    DateTime? deadline,
    String? imagePath,
  }) async {
    try {
      isSaving = true;
      errorMessage = null;
      notifyListeners();

      final todo = TodoModel(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        title: title,
        description: description,
        createdAt: DateTime.now(),
        deadline: deadline,
        imagePath: imagePath,
      );

      await firestoreService.addTodo(todo);

      return true;
    } catch (error) {
      errorMessage = error.toString();
      return false;
    } finally {
      isSaving = false;
      notifyListeners();
    }
  }

  Future<bool> updateTodo({
    required TodoModel todo,
    required String title,
    required String description,
    DateTime? deadline,
    String? imagePath,
  }) async {
    try {
      isSaving = true;
      errorMessage = null;
      notifyListeners();

      todo.title = title;
      todo.description = description;
      todo.deadline = deadline;
      todo.imagePath = imagePath;

      await firestoreService.updateTodo(todo);

      return true;
    } catch (error) {
      errorMessage = error.toString();
      return false;
    } finally {
      isSaving = false;
      notifyListeners();
    }
  }

  Future<bool> deleteTodo(TodoModel todo) async {
    try {
      isSaving = true;
      errorMessage = null;
      notifyListeners();

      await firestoreService.deleteTodo(todo.id);

      return true;
    } catch (error) {
      errorMessage = error.toString();
      return false;
    } finally {
      isSaving = false;
      notifyListeners();
    }
  }

  Future<void> toggleDone(TodoModel todo) async {
    final oldValue = todo.isDone;

    todo.isDone = !todo.isDone;
    notifyListeners();

    try {
      await firestoreService.updateTodo(todo);
    } catch (error) {
      todo.isDone = oldValue;
      errorMessage = error.toString();
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _todoSubscription?.cancel();
    super.dispose();
  }
}
