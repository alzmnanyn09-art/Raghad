import 'package:get/get.dart';

class Localization extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
    'en_US': {
      // App
      'app_title': 'Samsung Notes',

      // Auth
      'login': 'Login',
      'register': 'Register',
      'email': 'Email',
      'password': 'Password',
      'name': 'Name',
      'login_btn': 'Login',
      'register_btn': 'Register',
      'no_account': 'Don\'t have an account?',
      'have_account': 'Already have an account?',

      // Notes
      'notes': 'Notes',
      'create_note': 'Create Note',
      'edit_note': 'Edit Note',
      'title': 'Title',
      'content': 'Content',
      'category': 'Category',
      'save': 'Save',
      'cancel': 'Cancel',
      'delete': 'Delete',
      'favorites': 'Favorites',
      'search': 'Search',

      // Settings
      'settings': 'Settings',
      'language': 'Language',
      'english': 'English',
      'arabic': 'Arabic',
      'logout': 'Logout',

      // Messages
      'login_success': 'Login successful',
      'login_error': 'Invalid email or password',
      'register_success': 'Registration successful',
      'note_created': 'Note created successfully',
      'note_updated': 'Note updated successfully',
      'note_deleted': 'Note deleted successfully',
      'no_notes': 'No notes yet',
      'create_first_note': 'Create your first note!',
      'please_enter_email': 'Please enter email',
      'please_enter_valid_email': 'Please enter valid email',
      'please_enter_password': 'Please enter password',
      'password_length_error': 'Password must be at least 6 characters',
      'confirm_password': 'Confirm Password',
      'passwords_not_match': 'Passwords do not match',
      'email_exists': 'Email already exists',
      'are_you_sure': 'Are you sure?',
      'delete_note': 'Delete Note',
    },
    'ar_SA': {
      // App
      'app_title': 'سامسونج نوتس',

      // Auth
      'login': 'تسجيل الدخول',
      'register': 'إنشاء حساب',
      'email': 'البريد الإلكتروني',
      'password': 'كلمة المرور',
      'name': 'الاسم',
      'login_btn': 'تسجيل الدخول',
      'register_btn': 'إنشاء حساب',
      'no_account': 'ليس لديك حساب؟',
      'have_account': 'لديك حساب بالفعل؟',

      // Notes
      'notes': 'الملاحظات',
      'create_note': 'إنشاء ملاحظة',
      'edit_note': 'تعديل ملاحظة',
      'title': 'العنوان',
      'content': 'المحتوى',
      'category': 'التصنيف',
      'save': 'حفظ',
      'cancel': 'إلغاء',
      'delete': 'حذف',
      'favorites': 'المفضلة',
      'search': 'بحث',

      // Settings
      'settings': 'الإعدادات',
      'language': 'اللغة',
      'english': 'الإنجليزية',
      'arabic': 'العربية',
      'logout': 'تسجيل الخروج',

      // Messages
      'login_success': 'تم تسجيل الدخول بنجاح',
      'login_error': 'البريد الإلكتروني أو كلمة المرور غير صحيحة',
      'register_success': 'تم إنشاء الحساب بنجاح',
      'note_created': 'تم إنشاء الملاحظة بنجاح',
      'note_updated': 'تم تحديث الملاحظة بنجاح',
      'note_deleted': 'تم حذف الملاحظة بنجاح',
      'no_notes': 'لا توجد ملاحظات بعد',
      'create_first_note': 'أنشئ ملاحظتك الأولى!',
      'please_enter_email': 'الرجاء إدخال البريد الإلكتروني',
      'please_enter_valid_email': 'الرجاء إدخال بريد إلكتروني صحيح',
      'please_enter_password': 'الرجاء إدخال كلمة المرور',
      'password_length_error': 'كلمة المرور يجب أن تكون 6 أحرف على الأقل',
      'confirm_password': 'تأكيد كلمة المرور',
      'passwords_not_match': 'كلمات المرور غير متطابقة',
      'email_exists': 'البريد الإلكتروني موجود بالفعل',
      'are_you_sure': 'هل أنت متأكد؟',
      'delete_note': 'حذف الملاحظة',
    },
  };
}