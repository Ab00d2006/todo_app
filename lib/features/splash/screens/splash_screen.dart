import 'package:flutter/material.dart';

import '../../../controllers/todo_controller.dart';
import '../../../core/constants/app_assets.dart';
import '../../auth/screens/sign_in_screen.dart';

class SplashScreen extends StatefulWidget {
  final TodoController todoController;

  const SplashScreen({
    super.key,
    required this.todoController,
  });

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Future.delayed(
      const Duration(seconds: 2),
      () {
        if (!mounted) {
          return;
        }

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => SignInScreen(
              todoController: widget.todoController,
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Image.asset(
          AppAssets.splash,
          width: 260,
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}
