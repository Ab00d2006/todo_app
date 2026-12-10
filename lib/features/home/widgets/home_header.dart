import 'package:flutter/material.dart';

import '../../../controllers/todo_controller.dart';
import '../../../core/constants/app_assets.dart';
import '../../profile/screens/profile_screen.dart';

class HomeHeader extends StatelessWidget {
  final TodoController todoController;

  const HomeHeader({
    super.key,
    required this.todoController,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 55,
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
      ),
      decoration: BoxDecoration(
        border: Border.all(
          color: Colors.blue,
          width: 2,
        ),
      ),
      child: Row(
        children: [
          Image.asset(
            AppAssets.homeLogo,
            width: 45,
            height: 45,
            fit: BoxFit.contain,
          ),

          const Spacer(),

          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ProfileScreen(
                    todoController:
                        todoController,
                  ),
                ),
              );
            },
            child: Image.asset(
              AppAssets.profileIcon,
              width: 30,
              height: 30,
              fit: BoxFit.contain,
            ),
          ),
        ],
      ),
    );
  }
}
