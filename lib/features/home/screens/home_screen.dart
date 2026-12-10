import 'package:flutter/material.dart';

import '../../../controllers/todo_controller.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/localization/translation_helper.dart';
import '../../todo/screens/add_todo_screen.dart';
import '../../todo/screens/todo_details_screen.dart';
import '../widgets/home_header.dart';
import '../widgets/todo_card.dart';

class HomeScreen extends StatelessWidget {
  final TodoController todoController;

  const HomeScreen({
    super.key,
    required this.todoController,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Column(
            children: [
              HomeHeader(
                todoController:
                    todoController,
              ),

              const SizedBox(height: 30),

              Expanded(
                child: AnimatedBuilder(
                  animation: todoController,
                  builder: (context, child) {
                    if (todoController.isLoading) {
                      return const Center(
                        child: CircularProgressIndicator(),
                      );
                    }

                    if (todoController.errorMessage != null) {
                      return Center(
                        child: Padding(
                          padding: const EdgeInsets.all(20),
                          child: Text(
                            '${translateText(context, 'firestore_error')}\n\n'
                            '${todoController.errorMessage}',
                            textAlign: TextAlign.center,
                          ),
                        ),
                      );
                    }

                    final todos =
                        todoController.todos;

                    if (todos.isEmpty) {
                      return Center(
                        child: Text(
                          translateText(
                            context,
                            'no_tasks',
                          ),
                          style:
                              const TextStyle(
                            color: Colors.grey,
                            fontSize: 18,
                          ),
                        ),
                      );
                    }

                    return ListView.separated(
                      itemCount: todos.length,
                      separatorBuilder:
                          (context, index) {
                        return const SizedBox(
                          height: 12,
                        );
                      },
                      itemBuilder:
                          (context, index) {
                        final todo =
                            todos[index];

                        return TodoCard(
                          todo: todo,
                          onDonePressed: () {
                            todoController
                                .toggleDone(todo);
                          },
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder:
                                    (context) =>
                                        TodoDetailsScreen(
                                  todoController:
                                      todoController,
                                  todo: todo,
                                ),
                              ),
                            );
                          },
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),

      floatingActionButton: Column(
        mainAxisAlignment:
            MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            heroTag: 'tips',
            mini: true,
            backgroundColor:
                AppColors.primary,
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) {
                  return AlertDialog(
                    title: Text(
                      translateText(
                        context,
                        'tip',
                      ),
                    ),
                    content: Text(
                      translateText(
                        context,
                        'tip_text',
                      ),
                    ),
                    actions: [
                      TextButton(
                        onPressed: () {
                          Navigator.pop(
                            context,
                          );
                        },
                        child: Text(
                          translateText(
                            context,
                            'ok',
                          ),
                        ),
                      ),
                    ],
                  );
                },
              );
            },
            child: const Icon(
              Icons.lightbulb_outline,
              color: Colors.white,
            ),
          ),

          const SizedBox(height: 10),

          FloatingActionButton(
            heroTag: 'add',
            backgroundColor:
                AppColors.primary,
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      AddTodoScreen(
                    todoController:
                        todoController,
                  ),
                ),
              );
            },
            child: const Icon(
              Icons.add,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}
