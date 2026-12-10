import 'package:flutter/material.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/localization/translation_helper.dart';
import '../../common/widgets/auth_text_field.dart';

class ForgetPasswordScreen extends StatefulWidget {
  const ForgetPasswordScreen({
    super.key,
  });

  @override
  State<ForgetPasswordScreen> createState() =>
      _ForgetPasswordScreenState();
}

class _ForgetPasswordScreenState
    extends State<ForgetPasswordScreen> {
  final formKey = GlobalKey<FormState>();

  final passwordController = TextEditingController();
  final confirmPasswordController =
      TextEditingController();

  bool hidePassword = true;
  bool hideConfirmPassword = true;

  @override
  void dispose() {
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  void changePassword() {
    if (!formKey.currentState!.validate()) {
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          translateText(
            context,
            'password_changed',
          ),
        ),
      ),
    );

    Navigator.pop(context);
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
              Align(
                alignment: Alignment.centerLeft,
                child: IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: const Icon(
                    Icons.arrow_back_ios,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              Image.asset(
                AppAssets.authImage,
                height: 170,
                fit: BoxFit.contain,
              ),

              const SizedBox(height: 80),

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

              const SizedBox(height: 12),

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

              const SizedBox(height: 20),

              SizedBox(
                height: 48,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        AppColors.primary,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: changePassword,
                  child: Text(
                    translateText(
                      context,
                      'change_password',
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
