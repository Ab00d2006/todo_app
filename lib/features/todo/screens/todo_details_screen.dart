import 'dart:io';

import 'package:flutter/material.dart';

import '../../../controllers/todo_controller.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/localization/translation_helper.dart';
import '../../../core/utils/date_helper.dart';
import '../../../models/todo_model.dart';
import '../widgets/delete_todo_sheet.dart';
import '../widgets/edit_todo_sheet.dart';

class TodoDetailsScreen extends StatelessWidget {
  final TodoController todoController;
  final TodoModel todo;

  const TodoDetailsScreen({
    super.key,
    required this.todoController,
    required this.todo,
  });

  void openEditSheet(
    BuildContext context,
  ) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor:
          Colors.transparent,
      builder: (context) {
        return EditTodoSheet(
          todoController:
              todoController,
          todo: todo,
        );
      },
    );
  }

  void openDeleteSheet(
    BuildContext context,
  ) {
    showModalBottomSheet(
      context: context,
      backgroundColor:
          Colors.white,
      barrierColor: Colors.black45,
      builder: (context) {
        return DeleteTodoSheet(
          todoController:
              todoController,
          todo: todo,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: todoController,
      builder: (context, child) {
        return Scaffold(
          backgroundColor:
              AppColors.background,
          body: SafeArea(
            child: Padding(
              padding:
                  const EdgeInsets
                      .all(20),
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment
                        .start,
                children: [
                  Row(
                    children: [
                      IconButton(
                        onPressed: () {
                          Navigator.pop(
                            context,
                          );
                        },
                        icon:
                            const Icon(
                          Icons
                              .arrow_back_ios,
                        ),
                      ),

                      const Spacer(),

                      IconButton(
                        onPressed: () {
                          todoController
                              .toggleDone(
                            todo,
                          );
                        },
                        icon: Icon(
                          todo.isDone
                              ? Icons
                                  .check_circle
                              : Icons
                                  .access_time,
                        ),
                      ),

                      IconButton(
                        onPressed: () {
                          openEditSheet(
                            context,
                          );
                        },
                        icon:
                            const Icon(
                          Icons
                              .edit_outlined,
                        ),
                      ),

                      IconButton(
                        onPressed: () {
                          openDeleteSheet(
                            context,
                          );
                        },
                        icon:
                            const Icon(
                          Icons
                              .delete_outline,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(
                    height: 15,
                  ),

                  Text(
                    todo.title,
                    style: TextStyle(
                      fontSize: 23,
                      fontWeight:
                          FontWeight.bold,
                      decoration:
                          todo.isDone
                              ? TextDecoration
                                  .lineThrough
                              : TextDecoration
                                  .none,
                    ),
                  ),

                  const SizedBox(
                    height: 18,
                  ),

                  Text(
                    todo.description,
                    style:
                        const TextStyle(
                      fontSize: 14,
                      height: 1.6,
                    ),
                  ),

                  if (todo.deadline !=
                      null) ...[
                    const SizedBox(
                      height: 20,
                    ),
                    Text(
                      '${translateText(context, 'deadline')}: '
                      '${formatDate(todo.deadline!)}',
                    ),
                  ],

                  if (todo.imagePath !=
                      null) ...[
                    const SizedBox(
                      height: 20,
                    ),
                    ClipRRect(
                      borderRadius:
                          BorderRadius
                              .circular(10),
                      child:
                          Image.file(
                        File(
                          todo.imagePath!,
                        ),
                        height: 160,
                        width:
                            double.infinity,
                        fit:
                            BoxFit.cover,
                      ),
                    ),
                  ],

                  const Spacer(),

                  Center(
                    child: Text(
                      '${translateText(context, 'created_at')} '
                      '${formatDate(todo.createdAt)}',
                      style:
                          const TextStyle(
                        fontSize: 12,
                      ),
                    ),
                  ),

                  const SizedBox(
                    height: 15,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
