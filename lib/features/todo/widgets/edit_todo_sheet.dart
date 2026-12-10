import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../../../controllers/todo_controller.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/localization/translation_helper.dart';
import '../../../core/utils/date_helper.dart';
import '../../../models/todo_model.dart';

class EditTodoSheet extends StatefulWidget {
  final TodoController todoController;
  final TodoModel todo;

  const EditTodoSheet({
    super.key,
    required this.todoController,
    required this.todo,
  });

  @override
  State<EditTodoSheet> createState() =>
      _EditTodoSheetState();
}

class _EditTodoSheetState
    extends State<EditTodoSheet> {
  final formKey = GlobalKey<FormState>();

  late final TextEditingController
      titleController;

  late final TextEditingController
      descriptionController;

  late final TextEditingController
      deadlineController;

  DateTime? selectedDeadline;
  String? selectedImagePath;

  @override
  void initState() {
    super.initState();

    titleController =
        TextEditingController(
      text: widget.todo.title,
    );

    descriptionController =
        TextEditingController(
      text: widget.todo.description,
    );

    selectedDeadline =
        widget.todo.deadline;

    selectedImagePath =
        widget.todo.imagePath;

    deadlineController =
        TextEditingController(
      text: selectedDeadline == null
          ? ''
          : formatDate(
              selectedDeadline!,
            ),
    );
  }

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    deadlineController.dispose();

    super.dispose();
  }

  Future<void> pickDeadline() async {
    final date =
        await showDatePicker(
      context: context,
      initialDate:
          selectedDeadline ??
              DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2035),
    );

    if (date == null) {
      return;
    }

    setState(() {
      selectedDeadline = date;
      deadlineController.text =
          formatDate(date);
    });
  }

  Future<void> pickImage() async {
    final image =
        await ImagePicker().pickImage(
      source: ImageSource.gallery,
    );

    if (image == null) {
      return;
    }

    setState(() {
      selectedImagePath =
          image.path;
    });
  }

  Future<void> saveEdit() async {
    if (!formKey.currentState!
        .validate()) {
      return;
    }

    final success = await widget.todoController.updateTodo(
      todo: widget.todo,
      title:
          titleController.text.trim(),
      description:
          descriptionController.text
              .trim(),
      deadline: selectedDeadline,
      imagePath: selectedImagePath,
    );

    if (!mounted) {
      return;
    }

    if (success) {
      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            translateText(
              context,
              'save_failed',
            ),
          ),
        ),
      );
    }
  }

  InputDecoration inputDecoration({
    required String hint,
    IconData? suffixIcon,
  }) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(
        color: Colors.white70,
      ),
      suffixIcon: suffixIcon == null
          ? null
          : Icon(
              suffixIcon,
              color: Colors.white,
            ),
      enabledBorder:
          OutlineInputBorder(
        borderSide:
            const BorderSide(
          color: Colors.white,
          width: 2,
        ),
        borderRadius:
            BorderRadius.circular(10),
      ),
      focusedBorder:
          OutlineInputBorder(
        borderSide:
            const BorderSide(
          color: Colors.white,
          width: 2,
        ),
        borderRadius:
            BorderRadius.circular(10),
      ),
      errorBorder:
          OutlineInputBorder(
        borderSide:
            const BorderSide(
          color: Colors.red,
        ),
        borderRadius:
            BorderRadius.circular(10),
      ),
      focusedErrorBorder:
          OutlineInputBorder(
        borderSide:
            const BorderSide(
          color: Colors.red,
        ),
        borderRadius:
            BorderRadius.circular(10),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 12,
        bottom:
            MediaQuery.of(context)
                    .viewInsets
                    .bottom +
                10,
      ),
      decoration:
          const BoxDecoration(
        color: AppColors.sheetPink,
        borderRadius:
            BorderRadius.vertical(
          top: Radius.circular(20),
        ),
      ),
      child: Form(
        key: formKey,
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                width: 65,
                height: 5,
                decoration:
                    BoxDecoration(
                  color: Colors.white,
                  borderRadius:
                      BorderRadius
                          .circular(20),
                ),
              ),

              const SizedBox(
                height: 14,
              ),

              TextFormField(
                controller:
                    titleController,
                style:
                    const TextStyle(
                  color: Colors.white,
                ),
                decoration:
                    inputDecoration(
                  hint: translateText(
                    context,
                    'title',
                  ),
                ),
                validator: (value) {
                  if (value == null ||
                      value
                          .trim()
                          .isEmpty) {
                    return translateText(
                      context,
                      'title_required',
                    );
                  }

                  return null;
                },
              ),

              const SizedBox(
                height: 14,
              ),

              TextFormField(
                controller:
                    descriptionController,
                maxLines: 9,
                style:
                    const TextStyle(
                  color: Colors.white,
                ),
                decoration:
                    inputDecoration(
                  hint: translateText(
                    context,
                    'description',
                  ),
                ),
                validator: (value) {
                  if (value == null ||
                      value
                          .trim()
                          .isEmpty) {
                    return translateText(
                      context,
                      'description_required',
                    );
                  }

                  return null;
                },
              ),

              const SizedBox(
                height: 14,
              ),

              TextFormField(
                controller:
                    deadlineController,
                readOnly: true,
                onTap: pickDeadline,
                style:
                    const TextStyle(
                  color: Colors.white,
                ),
                decoration:
                    inputDecoration(
                  hint: translateText(
                    context,
                    'deadline_optional',
                  ),
                  suffixIcon:
                      Icons.calendar_month,
                ),
              ),

              const SizedBox(
                height: 14,
              ),

              InkWell(
                onTap: pickImage,
                child: Container(
                  height: 50,
                  padding:
                      const EdgeInsets
                          .symmetric(
                    horizontal: 12,
                  ),
                  decoration:
                      BoxDecoration(
                    border: Border.all(
                      color:
                          Colors.white54,
                    ),
                    borderRadius:
                        BorderRadius
                            .circular(10),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          selectedImagePath ==
                                  null
                              ? translateText(
                                  context,
                                  'add_image_optional',
                                )
                              : translateText(
                                  context,
                                  'image_selected',
                                ),
                          style:
                              const TextStyle(
                            color: Colors
                                .white70,
                          ),
                        ),
                      ),
                      const Icon(
                        Icons
                            .image_outlined,
                        color:
                            Colors.white70,
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(
                height: 14,
              ),

              SizedBox(
                width:
                    double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: saveEdit,
                  style:
                      ElevatedButton
                          .styleFrom(
                    backgroundColor:
                        Colors.white,
                    foregroundColor:
                        AppColors
                            .lightPink,
                  ),
                  child: Text(
                    translateText(
                      context,
                      'edit_todo',
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
