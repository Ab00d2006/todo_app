import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../../../controllers/todo_controller.dart';
import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/localization/translation_helper.dart';
import '../../../core/utils/date_helper.dart';

class AddTodoScreen extends StatefulWidget {
  final TodoController todoController;

  const AddTodoScreen({
    super.key,
    required this.todoController,
  });

  @override
  State<AddTodoScreen> createState() =>
      _AddTodoScreenState();
}

class _AddTodoScreenState
    extends State<AddTodoScreen> {
  final formKey = GlobalKey<FormState>();

  final titleController =
      TextEditingController();

  final descriptionController =
      TextEditingController();

  final deadlineController =
      TextEditingController();

  DateTime? selectedDeadline;
  String? selectedImagePath;

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    deadlineController.dispose();

    super.dispose();
  }

  Future<void> pickDeadline() async {
    final date = await showDatePicker(
      context: context,
      initialDate:
          selectedDeadline ?? DateTime.now(),
      firstDate: DateTime.now(),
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
      selectedImagePath = image.path;
    });
  }

  Future<void> addTodo() async {
    if (!formKey.currentState!.validate()) {
      return;
    }

    final success = await widget.todoController.addTodo(
      title: titleController.text.trim(),
      description:
          descriptionController.text.trim(),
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

  InputDecoration fieldDecoration({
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
      enabledBorder: OutlineInputBorder(
        borderSide: const BorderSide(
          color: Colors.white,
          width: 2,
        ),
        borderRadius:
            BorderRadius.circular(10),
      ),
      focusedBorder: OutlineInputBorder(
        borderSide: const BorderSide(
          color: Colors.white,
          width: 2,
        ),
        borderRadius:
            BorderRadius.circular(10),
      ),
      errorBorder: OutlineInputBorder(
        borderSide: const BorderSide(
          color: Colors.red,
        ),
        borderRadius:
            BorderRadius.circular(10),
      ),
      focusedErrorBorder:
          OutlineInputBorder(
        borderSide: const BorderSide(
          color: Colors.red,
        ),
        borderRadius:
            BorderRadius.circular(10),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding:
                  const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 10,
              ),
              child: Row(
                children: [
                  Image.asset(
                    AppAssets.homeLogo,
                    width: 45,
                    height: 45,
                  ),
                  const Spacer(),
                  Image.asset(
                    AppAssets.profileIcon,
                    width: 30,
                    height: 30,
                  ),
                ],
              ),
            ),

            Expanded(
              child: Container(
                width: double.infinity,
                padding:
                    const EdgeInsets.fromLTRB(
                  20,
                  12,
                  20,
                  20,
                ),
                decoration:
                    const BoxDecoration(
                  color:
                      AppColors.sheetPink,
                  borderRadius:
                      BorderRadius.vertical(
                    top:
                        Radius.circular(20),
                  ),
                ),
                child: Form(
                  key: formKey,
                  child: ListView(
                    children: [
                      Center(
                        child: Container(
                          width: 65,
                          height: 5,
                          decoration:
                              BoxDecoration(
                            color:
                                Colors.white,
                            borderRadius:
                                BorderRadius
                                    .circular(
                              20,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(
                        height: 15,
                      ),

                      TextFormField(
                        controller:
                            titleController,
                        style:
                            const TextStyle(
                          color:
                              Colors.white,
                        ),
                        decoration:
                            fieldDecoration(
                          hint:
                              translateText(
                            context,
                            'title',
                          ),
                        ),
                        validator:
                            (value) {
                          if (value ==
                                  null ||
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
                        maxLines: 11,
                        style:
                            const TextStyle(
                          color:
                              Colors.white,
                        ),
                        decoration:
                            fieldDecoration(
                          hint:
                              translateText(
                            context,
                            'description',
                          ),
                        ),
                        validator:
                            (value) {
                          if (value ==
                                  null ||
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
                          color:
                              Colors.white,
                        ),
                        decoration:
                            fieldDecoration(
                          hint:
                              translateText(
                            context,
                            'deadline_optional',
                          ),
                          suffixIcon: Icons
                              .calendar_month,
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
                            border:
                                Border.all(
                              color: Colors
                                  .white54,
                            ),
                            borderRadius:
                                BorderRadius
                                    .circular(
                              10,
                            ),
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
                                    color:
                                        Colors.white70,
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
                        height: 48,
                        child:
                            ElevatedButton(
                          onPressed:
                              addTodo,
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
                              'add_todo',
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
