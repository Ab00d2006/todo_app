import 'package:flutter/material.dart';

final ValueNotifier<String> appLanguageNotifier =
    ValueNotifier<String>('en');

const Map<String, Map<String, String>> _translations = {
  'en': {
    'sign_in': 'SIGN IN',
    'sign_up': 'SIGN UP',
    'email': 'Email',
    'password': 'Password',
    'full_name': 'Full Name',
    'confirm_password': 'Confirm Password',
    'forgot_password': 'Forgot Password?',
    'change_password': 'CHANGE PASSWORD',
    'new_password': 'New Password',
    'no_account': "Don't have an account?",
    'have_account': 'Have an account?',
    'email_required': 'Please enter your email',
    'invalid_email': 'Enter a valid email',
    'password_required': 'Please enter your password',
    'password_min': 'Password must be at least 6 characters',
    'name_required': 'Please enter your name',
    'name_short': 'Name is too short',
    'confirm_required': 'Please confirm your password',
    'passwords_not_match': 'Passwords do not match',
    'password_changed': 'Password changed successfully',
    'no_tasks': 'No Tasks Yet',
    'tip': 'Tip',
    'tip_text': 'Press + to add a new task.\nOpen a task to edit or delete it.',
    'ok': 'OK',
    'add_todo': 'ADD TODO',
    'edit_todo': 'EDIT TODO',
    'delete_todo': 'Delete TODO',
    'cancel': 'Cancel',
    'title': 'Title',
    'description': 'Description',
    'title_required': 'Please enter a title',
    'description_required': 'Please enter a description',
    'deadline_optional': 'Deadline (Optional)',
    'add_image_optional': 'Add Image (Optional)',
    'image_selected': 'Image selected',
    'deadline': 'Deadline',
    'created_at': 'Created at',
    'change_name': 'Change Name',
    'name': 'Name',
    'change_email': 'Change Email',
    'change_language': 'Change Language',
    'log_out': 'Log Out',
    'save': 'Save',
    'save_failed': 'Could not save the task. Please try again.',
    'delete_failed': 'Could not delete the task. Please try again.',
    'firestore_error': 'Could not load tasks from Firestore.',
  },
  'ar': {
    'sign_in': 'تسجيل الدخول',
    'sign_up': 'إنشاء حساب',
    'email': 'البريد الإلكتروني',
    'password': 'كلمة المرور',
    'full_name': 'الاسم بالكامل',
    'confirm_password': 'تأكيد كلمة المرور',
    'forgot_password': 'نسيت كلمة المرور؟',
    'change_password': 'تغيير كلمة المرور',
    'new_password': 'كلمة المرور الجديدة',
    'no_account': 'ليس لديك حساب؟',
    'have_account': 'لديك حساب بالفعل؟',
    'email_required': 'من فضلك أدخل البريد الإلكتروني',
    'invalid_email': 'أدخل بريدًا إلكترونيًا صحيحًا',
    'password_required': 'من فضلك أدخل كلمة المرور',
    'password_min': 'كلمة المرور يجب أن تكون 6 أحرف على الأقل',
    'name_required': 'من فضلك أدخل الاسم',
    'name_short': 'الاسم قصير جدًا',
    'confirm_required': 'من فضلك أكد كلمة المرور',
    'passwords_not_match': 'كلمتا المرور غير متطابقتين',
    'password_changed': 'تم تغيير كلمة المرور بنجاح',
    'no_tasks': 'لا توجد مهام حتى الآن',
    'tip': 'معلومة',
    'tip_text': 'اضغط + لإضافة مهمة جديدة.\nافتح المهمة لتعديلها أو حذفها.',
    'ok': 'حسنًا',
    'add_todo': 'إضافة مهمة',
    'edit_todo': 'تعديل المهمة',
    'delete_todo': 'حذف المهمة',
    'cancel': 'إلغاء',
    'title': 'العنوان',
    'description': 'الوصف',
    'title_required': 'من فضلك أدخل عنوان المهمة',
    'description_required': 'من فضلك أدخل وصف المهمة',
    'deadline_optional': 'الموعد النهائي (اختياري)',
    'add_image_optional': 'إضافة صورة (اختياري)',
    'image_selected': 'تم اختيار صورة',
    'deadline': 'الموعد النهائي',
    'created_at': 'تم الإنشاء في',
    'change_name': 'تغيير الاسم',
    'name': 'الاسم',
    'change_email': 'تغيير البريد الإلكتروني',
    'change_language': 'تغيير اللغة',
    'log_out': 'تسجيل الخروج',
    'save': 'حفظ',
    'save_failed': 'تعذر حفظ المهمة. حاول مرة أخرى.',
    'delete_failed': 'تعذر حذف المهمة. حاول مرة أخرى.',
    'firestore_error': 'تعذر تحميل المهام من Firestore.',
  },
};

String translateText(
  BuildContext context,
  String key,
) {
  final languageCode = appLanguageNotifier.value;

  return _translations[languageCode]?[key] ??
      _translations['en']?[key] ??
      key;
}

String currentLanguageCode(
  BuildContext context,
) {
  return appLanguageNotifier.value;
}

Future<void> changeAppLanguage(
  BuildContext context,
  String languageCode,
) async {
  if (languageCode != 'en' && languageCode != 'ar') {
    return;
  }

  appLanguageNotifier.value = languageCode;
}
