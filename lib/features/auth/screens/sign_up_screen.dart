import 'package:flutter/material.dart';

import '../../../controllers/todo_controller.dart';
import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/localization/translation_helper.dart';
import '../../common/widgets/auth_text_field.dart';
import '../../home/screens/home_screen.dart';

class SignUpScreen extends StatefulWidget {
  final TodoController todoController;

  const SignUpScreen({
    super.key,
    required this.todoController,
  });

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final formKey = GlobalKey<FormState>();

  final emailController = TextEditingController();
  final nameController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController =
      TextEditingController();

  bool hidePassword = true;
  bool hideConfirmPassword = true;

  @override
  void dispose() {
    emailController.dispose();
    nameController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  void signUp() {
    if (!formKey.currentState!.validate()) {
      return;
    }

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (context) => HomeScreen(
          todoController: widget.todoController,
        ),
      ),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Form(
          key: formKey,
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              const SizedBox(height: 30),

              Image.asset(
                AppAssets.authImage,
                height: 160,
                fit: BoxFit.contain,
              ),

              const SizedBox(height: 45),

              AuthTextField(
                controller: emailController,
                hintText: translateText(
                  context,
                  'email',
                ),
                keyboardType:
                    TextInputType.emailAddress,
                validator: (value) {
                  if (value == null ||
                      value.trim().isEmpty) {
                    return translateText(
                      context,
                      'email_required',
                    );
                  }

                  final email = value.trim();

                  if (!email.contains('@') ||
                      !email.contains('.')) {
                    return translateText(
                      context,
                      'invalid_email',
                    );
                  }

                  return null;
                },
              ),

              const SizedBox(height: 10),

              AuthTextField(
                controller: nameController,
                hintText: translateText(
                  context,
                  'full_name',
                ),
                validator: (value) {
                  if (value == null ||
                      value.trim().isEmpty) {
                    return translateText(
                      context,
                      'name_required',
                    );
                  }

                  if (value.trim().length < 2) {
                    return translateText(
                      context,
                      'name_short',
                    );
                  }

                  return null;
                },
              ),

              const SizedBox(height: 10),

              AuthTextField(
                controller: passwordController,
                hintText: translateText(
                  context,
                  'password',
                ),
                obscureText: hidePassword,
                suffixIcon: IconButton(
                  onPressed: () {
                    setState(() {
                      hidePassword = !hidePassword;
                    });
                  },
                  icon: Icon(
                    hidePassword
                        ? Icons.visibility_off
                        : Icons.visibility,
                  ),
                ),
                validator: (value) {
                  if (value == null ||
                      value.isEmpty) {
                    return translateText(
                      context,
                      'password_required',
                    );
                  }

                  if (value.length < 6) {
                    return translateText(
                      context,
                      'password_min',
                    );
                  }

                  return null;
                },
              ),

              const SizedBox(height: 10),

              AuthTextField(
                controller: confirmPasswordController,
                hintText: translateText(
                  context,
                  'confirm_password',
                ),
                obscureText: hideConfirmPassword,
                suffixIcon: IconButton(
                  onPressed: () {
                    setState(() {
                      hideConfirmPassword =
                          !hideConfirmPassword;
                    });
                  },
                  icon: Icon(
                    hideConfirmPassword
                        ? Icons.visibility_off
                        : Icons.visibility,
                  ),
                ),
                validator: (value) {
                  if (value == null ||
                      value.isEmpty) {
                    return translateText(
                      context,
                      'confirm_required',
                    );
                  }

                  if (value !=
                      passwordController.text) {
                    return translateText(
                      context,
                      'passwords_not_match',
                    );
                  }

                  return null;
                },
              ),

              const SizedBox(height: 18),

              SizedBox(
                height: 48,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        AppColors.primary,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: signUp,
                  child: Text(
                    translateText(
                      context,
                      'sign_up',
                    ),
                  ),
                ),
              ),

              Row(
                mainAxisAlignment:
                    MainAxisAlignment.center,
                children: [
                  Text(
                    translateText(
                      context,
                      'have_account',
                    ),
                    style: const TextStyle(
                      color: Colors.grey,
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: Text(
                      translateText(
                        context,
                        'sign_in',
                      ),
                      style: const TextStyle(
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
