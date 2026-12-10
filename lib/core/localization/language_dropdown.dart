import 'package:flutter/material.dart';

import 'translation_helper.dart';

class LanguageDropdown extends StatelessWidget {
  const LanguageDropdown({super.key});

  @override
  Widget build(BuildContext context) {
    final currentLanguage = currentLanguageCode(context);

    return DropdownMenu<String>(
      key: ValueKey(currentLanguage),
      width: 90,
      inputDecorationTheme: const InputDecorationTheme(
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
    );
  }
}
