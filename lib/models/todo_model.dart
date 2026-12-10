import 'package:cloud_firestore/cloud_firestore.dart';

class TodoModel {
  final String id;
  String title;
  String description;
  final DateTime createdAt;
  DateTime? deadline;
  String? imagePath;
  bool isDone;

  TodoModel({
    required this.id,
    required this.title,
    required this.description,
    required this.createdAt,
    this.deadline,
    this.imagePath,
    this.isDone = false,
  });

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'createdAt': Timestamp.fromDate(createdAt),
      'deadline': deadline == null
          ? null
          : Timestamp.fromDate(deadline!),
      'imagePath': imagePath,
      'isDone': isDone,
    };
  }

  factory TodoModel.fromDocument(
    DocumentSnapshot<Map<String, dynamic>> document,
  ) {
    final data = document.data() ?? {};

    final createdAtValue = data['createdAt'];
    final deadlineValue = data['deadline'];

    return TodoModel(
      id: document.id,
      title: data['title']?.toString() ?? '',
      description: data['description']?.toString() ?? '',
      createdAt: createdAtValue is Timestamp
          ? createdAtValue.toDate()
          : DateTime.now(),
      deadline: deadlineValue is Timestamp
          ? deadlineValue.toDate()
          : null,
      imagePath: data['imagePath']?.toString(),
      isDone: data['isDone'] == true,
    );
  }
}
