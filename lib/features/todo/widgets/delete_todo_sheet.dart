import 'package:flutter/material.dart';

import '../../../controllers/todo_controller.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/localization/translation_helper.dart';
import '../../../models/todo_model.dart';

class DeleteTodoSheet extends StatelessWidget {
  final TodoController todoController;
  final TodoModel todo;

  const DeleteTodoSheet({
    super.key,
    required this.todoController,
    required this.todo,
  });

  Future<void> deleteTodo(BuildContext context) async {
    final success = await todoController.deleteTodo(todo);

    if (!context.mounted) {
      return;
    }

    if (success) {
      Navigator.pop(context);
      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            translateText(
              context,
              'delete_failed',
            ),
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: todoController,
      builder: (context, child) {
        return Container(
          padding: const EdgeInsets.all(20),
          child: SafeArea(
            top: false,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: AppColors.primary,
                    ),
                    onPressed: todoController.isSaving
                        ? null
                        : () => deleteTodo(context),
                    child: Text(
                      translateText(
                        context,
                        'delete_todo',
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.green,
                    ),
                    onPressed: todoController.isSaving
                        ? null
                        : () {
                            Navigator.pop(context);
                          },
                    child: Text(
                      translateText(
                        context,
                        'cancel',
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
