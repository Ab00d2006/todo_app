import 'package:flutter/material.dart';

import '../../../controllers/todo_controller.dart';
import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/localization/translation_helper.dart';
import '../../common/widgets/auth_text_field.dart';
import '../../home/screens/home_screen.dart';
import 'forget_password_screen.dart';
import 'sign_up_screen.dart';

class SignInScreen extends StatefulWidget {
  final TodoController todoController;

  const SignInScreen({
    super.key,
    required this.todoController,
  });

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final formKey = GlobalKey<FormState>();

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool hidePassword = true;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void signIn() {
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
    final currentLanguage =
        currentLanguageCode(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Form(
          key: formKey,
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: DropdownMenu<String>(
                  key: ValueKey(currentLanguage),
                  width: 90,

                  inputDecorationTheme:
                      const InputDecorationTheme(
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    contentPadding: EdgeInsets.zero,
                    isDense: true,
                  ),

                  textStyle: const TextStyle(
                    color: Color(0xFFE91E63),
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),

                  trailingIcon: const Icon(
                    Icons.arrow_forward_ios_rounded,
                    size: 14,
                    color: Color(0xFFE91E63),
                  ),

                  selectedTrailingIcon: const Icon(
                    Icons.arrow_downward_rounded,
                    size: 14,
                    color: Color(0xFFE91E63),
                  ),

                  initialSelection: currentLanguage,

                  dropdownMenuEntries: const [
                    DropdownMenuEntry(
                      value: 'en',
                      label: 'Eng',
                    ),
                    DropdownMenuEntry(
                      value: 'ar',
                      label: 'Ar',
                    ),
                  ],

                  onSelected: (value) async {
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

              const SizedBox(height: 30),

              Image.asset(
                AppAssets.authImage,
                height: 180,
                fit: BoxFit.contain,
              ),

              const SizedBox(height: 70),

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

              const SizedBox(height: 12),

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

              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            const ForgetPasswordScreen(),
                      ),
                    );
                  },
                  child: Text(
                    translateText(
                      context,
                      'forgot_password',
                    ),
                    style: const TextStyle(
                      color: Colors.grey,
                      fontSize: 12,
                    ),
                  ),
                ),
              ),

              SizedBox(
                height: 48,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        AppColors.primary,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: signIn,
                  child: Text(
                    translateText(
                      context,
                      'sign_in',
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
                      'no_account',
                    ),
                    style: const TextStyle(
                      color: Colors.grey,
                      fontSize: 12,
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              SignUpScreen(
                            todoController:
                                widget.todoController,
                          ),
                        ),
                      );
                    },
                    child: Text(
                      translateText(
                        context,
                        'sign_up',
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
