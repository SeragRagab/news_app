// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get goHome => 'الذهاب للرئيسية';

  @override
  String get home => 'الرئيسية';

  @override
  String get darkMode => 'الوضع الداكن';

  @override
  String get language => 'اللغة';

  @override
  String get skip => 'تخطي';

  @override
  String get next => 'التالي';

  @override
  String get getStarted => 'ابدأ الآن';

  @override
  String get title1 => 'تابع أخبار العالم';

  @override
  String get desc1 => 'تابع أهم الأخبار من كبرى المؤسسات الإخبارية حول العالم.';

  @override
  String get title2 => 'استكشف الأقسام والمصادر الموثوقة';

  @override
  String get desc2 => 'تنقل بسهولة بين الأقسام والناشرين.';

  @override
  String get title3 => 'اقرأ بالعربية والإنجليزية';

  @override
  String get desc3 => 'بدّل بين اللغتين مع الوضع الفاتح والداكن.';

  @override
  String get morningBriefing => 'موجز الصباح';

  @override
  String get categories => 'الأقسام';

  @override
  String get general => 'عام';

  @override
  String get sports => 'رياضة';

  @override
  String get technology => 'تكنولوجيا';

  @override
  String get business => 'أعمال';

  @override
  String get entertainment => 'ترفيه';

  @override
  String get health => 'صحة';

  @override
  String get science => 'علوم';

  @override
  String get allNews => 'كل الأخبار';

  @override
  String get allNewsDesc => 'أهم الأخبار من كل المصادر الموثوقة.';

  @override
  String get viewAll => 'عرض الكل';

  @override
  String get allSources => 'كل المصادر';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get noArticles => 'لا توجد أخبار';

  @override
  String get loadError => 'تعذر تحميل الأخبار.';

  @override
  String get readFull => 'اقرأ المقال كاملًا';

  @override
  String get cannotOpen => 'تعذر فتح المقال';

  @override
  String get loadMore => 'عرض المزيد';

  @override
  String get searchHint => 'ابحث في الأخبار...';

  @override
  String get liveUpdates => 'تحديث مباشر';

  @override
  String get storiesToday => '142 خبر اليوم';

  @override
  String get topics => '7 أقسام';

  @override
  String stories(int count) {
    return '$count خبر';
  }

  @override
  String get scienceExtra => 'الفضاء والمناخ والفيزياء';

  @override
  String get globalEditorial => 'تحرير عالمي';

  @override
  String get preferences => 'التفضيلات';

  @override
  String get themeMode => 'المظهر';

  @override
  String minutesAgo(int count) {
    return 'منذ $count د';
  }

  @override
  String hoursAgo(int count) {
    return 'منذ $count س';
  }

  @override
  String daysAgo(int count) {
    return 'منذ $count يوم';
  }

  @override
  String get linkCopied => 'تم نسخ الرابط';

  @override
  String byAuthor(String name) {
    return 'بقلم $name';
  }
}
