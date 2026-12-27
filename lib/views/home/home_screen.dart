//import 'package:flutter/material.dart';
//import '../../core/theme/app_colors.dart';
//import '../../models/category_model.dart';
//
//class HomeScreen extends StatelessWidget {
//  const HomeScreen({super.key});
//
//  void _openFeed(BuildContext context, {String? categoryId, required String title}) {
//    // في الخطوة الجاية هنربط هنا بشاشة 4. All News & Sources Feed
//    ScaffoldMessenger.of(context).showSnackBar(
//      SnackBar(content: Text('Opening: $title')),
//    );
//  }
//
//  @override
//  Widget build(BuildContext context) {
//    final gridCategories = CategoryModel.allCategories.take(6).toList();
//    final scienceCategory = CategoryModel.allCategories.last;
//
//    return Scaffold(
//      drawer: Drawer(
//        child: SafeArea(
//          child: Column(
//            children: [
//              const SizedBox(height: 16),
//              const Text(
//                'PulseNews Settings',
//                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//              ),
//              const Divider(height: 32),
//              ListTile(
//                leading: const Icon(Icons.home_outlined),
//                title: const Text('Home'),
//                onTap: () => Navigator.pop(context),
//              ),
//              const ListTile(
//                leading: Icon(Icons.dark_mode_outlined),
//                title: Text('Dark Mode (هنربطها بالـ Cubit)'),
//              ),
//              const ListTile(
//                leading: Icon(Icons.translate_rounded),
//                title: Text('Language: EN / AR (هنربطها بالـ l10n)'),
//              ),
//            ],
//          ),
//        ),
//      ),
//      body: SafeArea(
//        child: Builder(
//          builder: (scaffoldContext) {
//            return SingleChildScrollView(
//              padding: const EdgeInsets.all(16),
//              child: Column(
//                crossAxisAlignment: CrossAxisAlignment.start,
//                children: [
//                  // Top Bar
//                  Row(
//                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                    children: [
//                      _CircleIconButton(
//                        icon: Icons.menu_rounded,
//                        onTap: () => Scaffold.of(scaffoldContext).openDrawer(),
//                      ),
//                      const Row(
//                        children: [
//                          CircleAvatar(
//                            radius: 4,
//                            backgroundColor: AppColors.accentCoral,
//                          ),
//                          SizedBox(width: 8),
//                          Text(
//                            'PulseNews',
//                            style: TextStyle(
//                              fontSize: 18,
//                              fontWeight: FontWeight.bold,
//                            ),
//                          ),
//                        ],
//                      ),
//                      _CircleIconButton(
//                        icon: Icons.search_rounded,
//                        onTap: () => _openFeed(context, title: 'Search News'),
//                      ),
//                    ],
//                  ),
//                  const SizedBox(height: 24),
//
//                  // Welcome Header
//                  const Text(
//                    'Thursday, Dec 24',
//                    style: TextStyle(
//                      fontSize: 12,
//                      fontWeight: FontWeight.w600,
//                      color: AppColors.primaryBlue,
//                    ),
//                  ),
//                  const SizedBox(height: 4),
//                  const Text(
//                    'Morning Briefing',
//                    style: TextStyle(
//                      fontSize: 26,
//                      fontWeight: FontWeight.bold,
//                    ),
//                  ),
//                  const SizedBox(height: 16),
//
//                  // All News Featured Card
//                  Container(
//                    width: double.infinity,
//                    padding: const EdgeInsets.all(20),
//                    decoration: BoxDecoration(
//                      color: AppColors.deepNavy,
//                      borderRadius: BorderRadius.circular(20),
//                    ),
//                    child: Column(
//                      crossAxisAlignment: CrossAxisAlignment.start,
//                      children: [
//                        Row(
//                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                          children: [
//                            Container(
//                              padding: const EdgeInsets.symmetric(
//                                horizontal: 10,
//                                vertical: 4,
//                              ),
//                              decoration: BoxDecoration(
//                                color: AppColors.accentCoral,
//                                borderRadius: BorderRadius.circular(20),
//                              ),
//                              child: const Row(
//                                children: [
//                                  Icon(Icons.circle, size: 6, color: Colors.white),
//                                  SizedBox(width: 6),
//                                  Text(
//                                    'Live Updates',
//                                    style: TextStyle(
//                                      color: Colors.white,
//                                      fontSize: 11,
//                                      fontWeight: FontWeight.w600,
//                                    ),
//                                  ),
//                                ],
//                              ),
//                            ),
//                            const Text(
//                              'All Sources',
//                              style: TextStyle(color: Colors.white70, fontSize: 12),
//                            ),
//                          ],
//                        ),
//                        const SizedBox(height: 16),
//                        const Text(
//                          'All News',
//                          style: TextStyle(
//                            color: Colors.white,
//                            fontSize: 22,
//                            fontWeight: FontWeight.bold,
//                          ),
//                        ),
//                        const SizedBox(height: 8),
//                        const Text(
//                          'Global headlines across technology, sports, business, and trusted sources.',
//                          style: TextStyle(
//                            color: Colors.white70,
//                            fontSize: 13,
//                            height: 1.4,
//                          ),
//                        ),
//                        const SizedBox(height: 20),
//                        Row(
//                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                          children: [
//                            const Text(
//                              'BBC • Reuters • CNN',
//                              style: TextStyle(color: Colors.white60, fontSize: 12),
//                            ),
//                            InkWell(
//                              onTap: () => _openFeed(context, title: 'All News'),
//                              borderRadius: BorderRadius.circular(24),
//                              child: Container(
//                                padding: const EdgeInsets.symmetric(
//                                  horizontal: 18,
//                                  vertical: 10,
//                                ),
//                                decoration: BoxDecoration(
//                                  color: AppColors.accentCoral,
//                                  borderRadius: BorderRadius.circular(24),
//                                ),
//                                child: const Row(
//                                  children: [
//                                    Text(
//                                      'View All',
//                                      style: TextStyle(
//                                        color: Colors.white,
//                                        fontWeight: FontWeight.bold,
//                                        fontSize: 13,
//                                      ),
//                                    ),
//                                    SizedBox(width: 6),
//                                    Icon(
//                                      Icons.arrow_forward_rounded,
//                                      color: Colors.white,
//                                      size: 16,
//                                    ),
//                                  ],
//                                ),
//                              ),
//                            ),
//                          ],
//                        ),
//                      ],
//                    ),
//                  ),
//                  const SizedBox(height: 24),
//
//                  // Categories Header
//                  Row(
//                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                    children: [
//                      const Text(
//                        'Categories',
//                        style: TextStyle(
//                          fontSize: 18,
//                          fontWeight: FontWeight.bold,
//                        ),
//                      ),
//                      Text(
//                        '${CategoryModel.allCategories.length} topics',
//                        style: const TextStyle(fontSize: 12, color: Colors.blueGrey),
//                      ),
//                    ],
//                  ),
//                  const SizedBox(height: 12),
//
//                  // 6 Categories Grid
//                  GridView.builder(
//                    shrinkWrap: true,
//                    physics: const NeverScrollableScrollPhysics(),
//                    itemCount: gridCategories.length,
//                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//                      crossAxisCount: 2,
//                      crossAxisSpacing: 12,
//                      mainAxisSpacing: 12,
//                      childAspectRatio: 1.25,
//                    ),
//                    itemBuilder: (context, index) {
//                      final cat = gridCategories[index];
//                      return _CategoryCard(
//                        category: cat,
//                        onTap: () => _openFeed(
//                          context,
//                          categoryId: cat.id,
//                          title: cat.title,
//                        ),
//                      );
//                    },
//                  ),
//                  const SizedBox(height: 12),
//
//                  // Science Full-Width Card
//                  SizedBox(
//                    height: 84,
//                    width: double.infinity,
//                    child: _CategoryCard(
//                      category: scienceCategory,
//                      isWide: true,
//                      onTap: () => _openFeed(
//                        context,
//                        categoryId: scienceCategory.id,
//                        title: scienceCategory.title,
//                      ),
//                    ),
//                  ),
//                ],
//              ),
//            );
//          },
//        ),
//      ),
//    );
//  }
//}
//
//class _CircleIconButton extends StatelessWidget {
//  final IconData icon;
//  final VoidCallback onTap;
//
//  const _CircleIconButton({required this.icon, required this.onTap});
//
//  @override
//  Widget build(BuildContext context) {
//    return Material(
//      color: Theme.of(context).colorScheme.surface,
//      shape: const CircleBorder(),
//      elevation: 1,
//      shadowColor: Colors.black12,
//      child: InkWell(
//        onTap: onTap,
//        customBorder: const CircleBorder(),
//        child: Padding(
//          padding: const EdgeInsets.all(10),
//          child: Icon(icon, size: 22),
//        ),
//      ),
//    );
//  }
//}
//
//class _CategoryCard extends StatelessWidget {
//  final CategoryModel category;
//  final VoidCallback onTap;
//  final bool isWide;
//
//  const _CategoryCard({
//    required this.category,
//    required this.onTap,
//    this.isWide = false,
//  });
//
//  @override
//  Widget build(BuildContext context) {
//    return InkWell(
//      onTap: onTap,
//      borderRadius: BorderRadius.circular(16),
//      child: ClipRRect(
//        borderRadius: BorderRadius.circular(16),
//        child: Stack(
//          fit: StackFit.expand,
//          children: [
//            Image.asset(
//              category.imagePath,
//              fit: BoxFit.cover,
//              errorBuilder: (_, __, ___) => Container(
//                color: AppColors.deepNavy,
//              ),
//            ),
//            Container(
//              decoration: BoxDecoration(
//                gradient: LinearGradient(
//                  begin: Alignment.topCenter,
//                  end: Alignment.bottomCenter,
//                  colors: [
//                    Colors.black.withValues(alpha: 0.1),
//                    Colors.black.withValues(alpha: 0.78),
//                  ],
//                ),
//              ),
//            ),
//            Padding(
//              padding: const EdgeInsets.all(14),
//              child: isWide
//                  ? Row(
//                mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                crossAxisAlignment: CrossAxisAlignment.end,
//                children: [
//                  Column(
//                    crossAxisAlignment: CrossAxisAlignment.start,
//                    mainAxisAlignment: MainAxisAlignment.end,
//                    children: [
//                      Text(
//                        category.title,
//                        style: const TextStyle(
//                          color: Colors.white,
//                          fontSize: 16,
//                          fontWeight: FontWeight.bold,
//                        ),
//                      ),
//                      Text(
//                        category.subtitle,
//                        style: const TextStyle(
//                          color: Colors.white70,
//                          fontSize: 12,
//                        ),
//                      ),
//                    ],
//                  ),
//                  const Icon(
//                    Icons.chevron_right_rounded,
//                    color: Colors.white,
//                  ),
//                ],
//              )
//                  : Column(
//                crossAxisAlignment: CrossAxisAlignment.start,
//                mainAxisAlignment: MainAxisAlignment.end,
//                children: [
//                  Text(
//                    category.title,
//                    style: const TextStyle(
//                      color: Colors.white,
//                      fontSize: 16,
//                      fontWeight: FontWeight.bold,
//                    ),
//                  ),
//                  const SizedBox(height: 2),
//                  Text(
//                    category.subtitle,
//                    style: const TextStyle(
//                      color: Colors.white70,
//                      fontSize: 11,
//                    ),
//                  ),
//                ],
//              ),
//            ),
//          ],
//        ),
//      ),
//    );
//  }
//}
import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../l10n/app_localizations.dart';
import '../news/news_screen.dart';
import '../widgets/app_drawer.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _open(BuildContext context, String id, String title) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => NewsScreen(categoryId: id, title: title),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final date = MaterialLocalizations.of(context).formatFullDate(DateTime.now());
    final categories = [
      ('general', l.general),
      ('sports', l.sports),
      ('technology', l.technology),
      ('business', l.business),
      ('entertainment', l.entertainment),
      ('health', l.health),
      ('science', l.science),
    ];

    Widget card((String, String) c) {
      return GestureDetector(
        onTap: () => _open(context, c.$1, c.$2),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Stack(
            fit: StackFit.expand,
            children: [
              Transform.scale(
                scale: 1.18,
                child: Image.asset(
                  'assets/images/${c.$1}.png',
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) => Container(color: AppColors.navy),
                ),
              ),
              const DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Colors.transparent, Color(0xE60F2942)],
                  ),
                ),
              ),
              PositionedDirectional(
                start: 12,
                bottom: 12,
                child: Text(
                  c.$2,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('PulseNews')),
      drawer: const AppDrawer(),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 430),
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(date, style: const TextStyle(color: AppColors.blue)),
              Text(l.morningBriefing,
                  style: const TextStyle(
                      fontSize: 24, fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.navy,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l.allNews,
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    Text(l.allNewsDesc,
                        style: const TextStyle(color: Colors.white70)),
                    const SizedBox(height: 12),
                    Align(
                      alignment: AlignmentDirectional.centerEnd,
                      child: FilledButton(
                        style: FilledButton.styleFrom(
                          backgroundColor: AppColors.orange,
                          foregroundColor: AppColors.navy,
                        ),
                        onPressed: () => _open(context, 'all', l.allNews),
                        child: Text(l.viewAll),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Text(l.categories, style: const TextStyle(fontSize: 18)),
              const SizedBox(height: 12),
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 1.25,
                children: categories.take(6).map(card).toList(),
              ),
              const SizedBox(height: 12),
              SizedBox(height: 80, child: card(categories.last)),
            ],
          ),
        ),
      ),
    );
  }
}