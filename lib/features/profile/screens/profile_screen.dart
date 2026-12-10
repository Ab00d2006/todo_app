import 'package:flutter/material.dart';

import '../../../controllers/todo_controller.dart';
import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/localization/translation_helper.dart';
import '../../auth/screens/sign_in_screen.dart';

class ProfileScreen extends StatefulWidget {
  final TodoController todoController;

  const ProfileScreen({
    super.key,
    required this.todoController,
  });

  @override
  State<ProfileScreen> createState() =>
      _ProfileScreenState();
}

class _ProfileScreenState
    extends State<ProfileScreen> {
  String name = 'User';
  String email =
      'user@example.com';

  Future<void> editName() async {
    final formKey =
        GlobalKey<FormState>();

    final controller =
        TextEditingController(
      text: name,
    );

    await showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(
            translateText(
              dialogContext,
              'change_name',
            ),
          ),
          content: Form(
            key: formKey,
            child:
                TextFormField(
              controller:
                  controller,
              decoration:
                  InputDecoration(
                hintText:
                    translateText(
                  dialogContext,
                  'name',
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
                    dialogContext,
                    'name_required',
                  );
                }

                if (value
                        .trim()
                        .length <
                    2) {
                  return translateText(
                    dialogContext,
                    'name_short',
                  );
                }

                return null;
              },
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(
                  dialogContext,
                );
              },
              child: Text(
                translateText(
                  dialogContext,
                  'cancel',
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                if (!formKey
                    .currentState!
                    .validate()) {
                  return;
                }

                setState(() {
                  name = controller
                      .text
                      .trim();
                });

                Navigator.pop(
                  dialogContext,
                );
              },
              child: Text(
                translateText(
                  dialogContext,
                  'save',
                ),
              ),
            ),
          ],
        );
      },
    );

    controller.dispose();
  }

  Future<void> editEmail() async {
    final formKey =
        GlobalKey<FormState>();

    final controller =
        TextEditingController(
      text: email,
    );

    await showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(
            translateText(
              dialogContext,
              'change_email',
            ),
          ),
          content: Form(
            key: formKey,
            child:
                TextFormField(
              controller:
                  controller,
              keyboardType:
                  TextInputType
                      .emailAddress,
              decoration:
                  InputDecoration(
                hintText:
                    translateText(
                  dialogContext,
                  'email',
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
                    dialogContext,
                    'email_required',
                  );
                }

                final emailText =
                    value.trim();

                if (!emailText
                        .contains(
                          '@',
                        ) ||
                    !emailText
                        .contains(
                          '.',
                        )) {
                  return translateText(
                    dialogContext,
                    'invalid_email',
                  );
                }

                return null;
              },
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(
                  dialogContext,
                );
              },
              child: Text(
                translateText(
                  dialogContext,
                  'cancel',
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                if (!formKey
                    .currentState!
                    .validate()) {
                  return;
                }

                setState(() {
                  email = controller
                      .text
                      .trim();
                });

                Navigator.pop(
                  dialogContext,
                );
              },
              child: Text(
                translateText(
                  dialogContext,
                  'save',
                ),
              ),
            ),
          ],
        );
      },
    );

    controller.dispose();
  }

  Future<void>
      changePassword() async {
    final formKey =
        GlobalKey<FormState>();

    final passwordController =
        TextEditingController();

    final confirmController =
        TextEditingController();

    bool hidePassword = true;
    bool hideConfirmPassword = true;

    await showDialog(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder:
              (context, setDialogState) {
            return AlertDialog(
              title: Text(
                translateText(
                  dialogContext,
                  'change_password',
                ),
              ),
              content: Form(
                key: formKey,
                child: Column(
                  mainAxisSize:
                      MainAxisSize.min,
                  children: [
                    TextFormField(
                      controller:
                          passwordController,
                      obscureText:
                          hidePassword,
                      decoration:
                          InputDecoration(
                        hintText:
                            translateText(
                          dialogContext,
                          'new_password',
                        ),
                        suffixIcon:
                            IconButton(
                          onPressed: () {
                            setDialogState(
                              () {
                                hidePassword =
                                    !hidePassword;
                              },
                            );
                          },
                          icon: Icon(
                            hidePassword
                                ? Icons
                                    .visibility_off
                                : Icons
                                    .visibility,
                          ),
                        ),
                      ),
                      validator:
                          (value) {
                        if (value ==
                                null ||
                            value
                                .isEmpty) {
                          return translateText(
                            dialogContext,
                            'password_required',
                          );
                        }

                        if (value
                                .length <
                            6) {
                          return translateText(
                            dialogContext,
                            'password_min',
                          );
                        }

                        return null;
                      },
                    ),

                    const SizedBox(
                      height: 12,
                    ),

                    TextFormField(
                      controller:
                          confirmController,
                      obscureText:
                          hideConfirmPassword,
                      decoration:
                          InputDecoration(
                        hintText:
                            translateText(
                          dialogContext,
                          'confirm_password',
                        ),
                        suffixIcon:
                            IconButton(
                          onPressed: () {
                            setDialogState(
                              () {
                                hideConfirmPassword =
                                    !hideConfirmPassword;
                              },
                            );
                          },
                          icon: Icon(
                            hideConfirmPassword
                                ? Icons
                                    .visibility_off
                                : Icons
                                    .visibility,
                          ),
                        ),
                      ),
                      validator:
                          (value) {
                        if (value ==
                                null ||
                            value
                                .isEmpty) {
                          return translateText(
                            dialogContext,
                            'confirm_required',
                          );
                        }

                        if (value !=
                            passwordController
                                .text) {
                          return translateText(
                            dialogContext,
                            'passwords_not_match',
                          );
                        }

                        return null;
                      },
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(
                      dialogContext,
                    );
                  },
                  child: Text(
                    translateText(
                      dialogContext,
                      'cancel',
                    ),
                  ),
                ),
                ElevatedButton(
                  onPressed: () {
                    if (!formKey
                        .currentState!
                        .validate()) {
                      return;
                    }

                    Navigator.pop(
                      dialogContext,
                    );

                    ScaffoldMessenger.of(this.context).showSnackBar(
                      SnackBar(
                        content: Text(
                          translateText(
                            this.context,
                            'password_changed',
                          ),
                        ),
                      ),
                    );
                  },
                  child: Text(
                    translateText(
                      dialogContext,
                      'save',
                    ),
                  ),
                ),
              ],
            );
          },
        );
      },
    );

    passwordController.dispose();
    confirmController.dispose();
  }

  void logout() {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (context) =>
            SignInScreen(
          todoController:
              widget.todoController,
        ),
      ),
      (route) => false,
    );
  }

  Widget profileItem({
    required String title,
    required VoidCallback onTap,
  }) {
    return ListTile(
      contentPadding:
          EdgeInsets.zero,
      title: Text(
        title,
        style: const TextStyle(
          fontSize: 16,
        ),
      ),
      trailing: const Icon(
        Icons.arrow_forward_ios,
        size: 18,
      ),
      onTap: onTap,
    );
  }

  @override
  Widget build(BuildContext context) {
    final currentLanguage =
        currentLanguageCode(context);

    return Scaffold(
      backgroundColor:
          AppColors.background,
      body: SafeArea(
        child: ListView(
          padding:
              const EdgeInsets.all(
            20,
          ),
          children: [
            Align(
              alignment:
                  Alignment.centerLeft,
              child: IconButton(
                onPressed: () {
                  Navigator.pop(
                    context,
                  );
                },
                icon: const Icon(
                  Icons.arrow_back_ios,
                ),
              ),
            ),

            const SizedBox(
              height: 20,
            ),

            Image.asset(
              AppAssets
                  .profileIllustration,
              height: 220,
              fit: BoxFit.contain,
            ),

            const SizedBox(
              height: 45,
            ),

            profileItem(
              title: name,
              onTap: editName,
            ),

            profileItem(
              title: translateText(
                context,
                'change_email',
              ),
              onTap: editEmail,
            ),

            profileItem(
              title: translateText(
                context,
                'change_password',
              ),
              onTap: changePassword,
            ),

            ListTile(
              contentPadding:
                  EdgeInsets.zero,
              title: Text(
                translateText(
                  context,
                  'change_language',
                ),
                style:
                    const TextStyle(
                  fontSize: 16,
                ),
              ),
              trailing:
                  DropdownMenu<String>(
                key: ValueKey(
                  currentLanguage,
                ),
                width: 90,
                initialSelection:
                    currentLanguage,

                inputDecorationTheme:
                    const InputDecorationTheme(
                  border:
                      InputBorder.none,
                  enabledBorder:
                      InputBorder.none,
                  focusedBorder:
                      InputBorder.none,
                  contentPadding:
                      EdgeInsets.zero,
                  isDense: true,
                ),

                textStyle:
                    const TextStyle(
                  color:
                      Color(0xFFE91E63),
                  fontSize: 16,
                  fontWeight:
                      FontWeight.w500,
                ),

                trailingIcon:
                    const Icon(
                  Icons
                      .arrow_forward_ios_rounded,
                  size: 14,
                  color:
                      Color(0xFFE91E63),
                ),

                selectedTrailingIcon:
                    const Icon(
                  Icons
                      .arrow_downward_rounded,
                  size: 14,
                  color:
                      Color(0xFFE91E63),
                ),

                dropdownMenuEntries:
                    const [
                  DropdownMenuEntry(
                    value: 'en',
                    label: 'Eng',
                  ),
                  DropdownMenuEntry(
                    value: 'ar',
                    label: 'Ar',
                  ),
                ],

                onSelected:
                    (value) async {
                  if (value == null) {
                    return;
                  }

                  await changeAppLanguage(
                    context,
                    value,
                  );
                },
              ),
            ),

            const SizedBox(
              height: 10,
            ),

            TextButton(
              onPressed: logout,
              style:
                  TextButton.styleFrom(
                alignment:
                    Alignment
                        .centerLeft,
              ),
              child: Text(
                translateText(
                  context,
                  'log_out',
                ),
                style:
                    const TextStyle(
                  color:
                      AppColors.primary,
                  fontWeight:
                      FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
