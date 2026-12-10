import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

class LanguageButton extends StatefulWidget {
  const LanguageButton({super.key});

  @override
  State<LanguageButton> createState() => _LanguageButtonState();
}

class _LanguageButtonState extends State<LanguageButton> {
  late bool _isArabic;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _isArabic = Localizations.localeOf(context).languageCode == 'ar';
  }

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: () {
        setState(() => _isArabic = !_isArabic);
      },
      child: Text(
        _isArabic ? 'Switch to English' : 'Switch to Arabic',
        style: const TextStyle(
          color: AppColors.primary,
        ),
      ),
    );
  }
}
