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