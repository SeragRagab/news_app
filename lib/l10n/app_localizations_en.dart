// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get goHome => 'Go to Home';

  @override
  String get home => 'Home';

  @override
  String get darkMode => 'Dark Mode';

  @override
  String get language => 'Language';

  @override
  String get skip => 'Skip';

  @override
  String get next => 'Next';

  @override
  String get getStarted => 'Get Started';

  @override
  String get title1 => 'Stay Informed Globally';

  @override
  String get desc1 =>
      'Follow breaking stories from major newsrooms around the world.';

  @override
  String get title2 => 'Explore Categories & Trusted Sources';

  @override
  String get desc2 => 'Switch easily between categories and publishers.';

  @override
  String get title3 => 'Read Anywhere in Arabic & English';

  @override
  String get desc3 => 'Switch between languages with Light and Dark modes.';

  @override
  String get morningBriefing => 'Morning Briefing';

  @override
  String get categories => 'Categories';

  @override
  String get general => 'General';

  @override
  String get sports => 'Sports';

  @override
  String get technology => 'Technology';

  @override
  String get business => 'Business';

  @override
  String get entertainment => 'Entertainment';

  @override
  String get health => 'Health';

  @override
  String get science => 'Science';

  @override
  String get allNews => 'All News';

  @override
  String get allNewsDesc => 'Top stories from all trusted sources.';

  @override
  String get viewAll => 'View All';

  @override
  String get allSources => 'All Sources';

  @override
  String get retry => 'Retry';

  @override
  String get noArticles => 'No articles found';

  @override
  String get loadError => 'Unable to load the latest news.';

  @override
  String get readFull => 'Read Full Article';

  @override
  String get cannotOpen => 'Could not open the article';

  @override
  String get loadMore => 'Load more articles';

  @override
  String get searchHint => 'Search news...';

  @override
  String get liveUpdates => 'Live Updates';

  @override
  String get storiesToday => '142 stories today';

  @override
  String get topics => '7 topics';

  @override
  String stories(int count) {
    return '$count stories';
  }

  @override
  String get scienceExtra => 'Space, climate & physics';

  @override
  String get globalEditorial => 'Global Editorial';

  @override
  String get preferences => 'Preferences';

  @override
  String get themeMode => 'Theme Mode';

  @override
  String minutesAgo(int count) {
    return '${count}m ago';
  }

  @override
  String hoursAgo(int count) {
    return '${count}h ago';
  }

  @override
  String daysAgo(int count) {
    return '${count}d ago';
  }

  @override
  String get linkCopied => 'Link copied';

  @override
  String byAuthor(String name) {
    return 'By $name';
  }
}
