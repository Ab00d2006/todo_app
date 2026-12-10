import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/localization/translation_helper.dart';
import '../../../core/utils/date_helper.dart';
import '../../../models/todo_model.dart';

class TodoCard extends StatelessWidget {
  final TodoModel todo;
  final VoidCallback onTap;
  final VoidCallback onDonePressed;

  const TodoCard({
    super.key,
    required this.todo,
    required this.onTap,
    required this.onDonePressed,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: todo.isDone
              ? AppColors.lightPink
              : AppColors.primary,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    todo.title,
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight:
                          FontWeight.bold,
                      decoration: todo.isDone
                          ? TextDecoration.lineThrough
                          : TextDecoration.none,
                    ),
                  ),
                ),
                IconButton(
                  onPressed: onDonePressed,
                  icon: Icon(
                    todo.isDone
                        ? Icons.check_circle
                        : Icons.access_time,
                    color: Colors.white,
                    size: 19,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 4),

            Text(
              todo.description,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: Colors.white,
                decoration: todo.isDone
                    ? TextDecoration.lineThrough
                    : TextDecoration.none,
              ),
            ),

            const SizedBox(height: 18),

            Text(
              '${translateText(context, 'created_at')} '
              '${formatDate(todo.createdAt)}',
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 10,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
