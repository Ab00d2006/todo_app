import 'package:flutter/material.dart';

import 'controllers/todo_controller.dart';
import 'core/constants/app_colors.dart';
import 'core/localization/translation_helper.dart';
import 'features/splash/screens/splash_screen.dart';
import 'services/firestore_service.dart';

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late final FirestoreService firestoreService;
  late final TodoController todoController;

  @override
  void initState() {
    super.initState();

    firestoreService = FirestoreService();

    todoController = TodoController(
      firestoreService: firestoreService,
    );
  }

  @override
  void dispose() {
    todoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String>(
      valueListenable: appLanguageNotifier,
      builder: (context, languageCode, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'To Do App',
          theme: ThemeData(
            useMaterial3: true,
            scaffoldBackgroundColor: AppColors.background,
            colorScheme: ColorScheme.fromSeed(
              seedColor: AppColors.primary,
            ),
          ),
          builder: (context, child) {
            return Directionality(
              textDirection: languageCode == 'ar'
                  ? TextDirection.rtl
                  : TextDirection.ltr,
              child: child ?? const SizedBox.shrink(),
            );
          },
          home: SplashScreen(
            todoController: todoController,
          ),
        );
      },
    );
  }
}
