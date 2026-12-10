import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/todo_model.dart';

class FirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> get _todosCollection {
    return _firestore.collection('todos');
  }

  Stream<List<TodoModel>> watchTodos() {
    return _todosCollection
        .orderBy(
          'createdAt',
          descending: true,
        )
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map(
                (document) => TodoModel.fromDocument(document),
              )
              .toList(),
        );
  }

  Future<void> addTodo(TodoModel todo) async {
    await _todosCollection
        .doc(todo.id)
        .set(todo.toMap());
  }

  Future<void> updateTodo(TodoModel todo) async {
    await _todosCollection
        .doc(todo.id)
        .update(todo.toMap());
  }

  Future<void> deleteTodo(String todoId) async {
    await _todosCollection
        .doc(todoId)
        .delete();
  }
}
