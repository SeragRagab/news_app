import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart' show DateFormat;
import '../../core/theme/app_theme.dart';
import '../../l10n/app_localizations.dart';
import '../news/news_screen.dart';
import '../widgets/app_drawer.dart';

TextStyle _title(double size, Color color) => GoogleFonts.plusJakartaSans(
    fontSize: size, fontWeight: FontWeight.w600, color: color, height: 1.4);

TextStyle _body(double size, Color color,
    [FontWeight weight = FontWeight.w500]) =>
    GoogleFonts.inter(
        fontSize: size, fontWeight: weight, color: color, height: 1.4);

void _open(BuildContext context, String id, String title) => Navigator.push(
  context,
  MaterialPageRoute(
      builder: (_) => NewsScreen(categoryId: id, title: title)),
);

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).languageCode;
    final text = Theme.of(context).colorScheme.onSurface;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final grey = isDark ? const Color(0xFF95ADCC) : const Color(0xFF49607C);
    const light = Color(0xFF95ADCC);

    // أرقام تجريبية من التصميم
    final categories = [
      ('general', l.general, 38),
      ('sports', l.sports, 19),
      ('technology', l.technology, 26),
      ('business', l.business, 21),
      ('entertainment', l.entertainment, 14),
      ('health', l.health, 12),
    ];

    return Scaffold(
      drawer: const AppDrawer(),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 430),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Builder(
                      builder: (c) => _RoundButton(
                        icon: Icons.menu,
                        onTap: () => Scaffold.of(c).openDrawer(),
                      ),
                    ),
                    Row(children: [
                      const CircleAvatar(
                          radius: 4, backgroundColor: AppColors.orange),
                      const SizedBox(width: 8),
                      Text('PulseNews', style: _title(20, text)),
                    ]),
                    _RoundButton(
                      icon: Icons.search,
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => NewsScreen(
                              categoryId: 'all', title: l.allNews, startSearch: true),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Text(DateFormat('EEEE, MMM d', locale).format(DateTime.now()),
                    style: _body(12, AppColors.blue)),
                Text(l.morningBriefing,
                    style:
                    _title(24, text).copyWith(fontWeight: FontWeight.w700)),
                const SizedBox(height: 24),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.navy,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: const [
                      BoxShadow(
                          color: Color(0x240F2942),
                          blurRadius: 24,
                          offset: Offset(0, 8)),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            color: AppColors.orange,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 4),
                            child: Row(children: [
                              const CircleAvatar(
                                  radius: 4, backgroundColor: AppColors.navy),
                              const SizedBox(width: 4),
                              Text(l.liveUpdates,
                                  style: _body(12, AppColors.navy)),
                            ]),
                          ),
                          Text(l.storiesToday, style: _body(12, light)),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Text(l.allNews, style: _title(20, Colors.white)),
                      const SizedBox(height: 8),
                      Text(l.allNewsDesc,
                          style: _body(14, light, FontWeight.w400)),
                      const SizedBox(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('BBC • Reuters • CNN', style: _body(12, light)),
                          FilledButton(
                            style: FilledButton.styleFrom(
                              backgroundColor: AppColors.orange,
                              foregroundColor: AppColors.navy,
                              minimumSize: const Size(0, 48),
                              padding:
                              const EdgeInsets.symmetric(horizontal: 24),
                            ),
                            onPressed: () => _open(context, 'all', l.allNews),
                            child: Row(children: [
                              Text(l.viewAll,
                                  style: _body(
                                      14, AppColors.navy, FontWeight.w600)),
                              const SizedBox(width: 8),
                              const Icon(Icons.arrow_forward, size: 20),
                            ]),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(l.categories, style: _title(20, text)),
                    Text(l.topics, style: _body(12, grey)),
                  ],
                ),
                const SizedBox(height: 16),
                GridView(
                  shrinkWrap: true,
                  padding: EdgeInsets.zero,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 16,
                    crossAxisSpacing: 16,
                    mainAxisExtent: 138,
                  ),
                  children: [
                    for (final c in categories)
                      _CategoryCard(
                          id: c.$1, title: c.$2, subtitle: l.stories(c.$3)),
                  ],
                ),
                const SizedBox(height: 16),
                SizedBox(
                  height: 80,
                  child: _CategoryCard(
                    id: 'science',
                    title: l.science,
                    subtitle: '${l.stories(12)} • ${l.scienceExtra}',
                    wide: true,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _RoundButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _RoundButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onTap,
      icon: Icon(icon),
      style: IconButton.styleFrom(
        fixedSize: const Size(48, 48),
        backgroundColor: Theme.of(context).colorScheme.surface,
        foregroundColor: Theme.of(context).colorScheme.onSurface,
        elevation: 2,
        shadowColor: const Color(0x330F2942),
      ),
    );
  }
}

class _CategoryCard extends StatelessWidget {
  final String id, title, subtitle;
  final bool wide;
  const _CategoryCard({
    required this.id,
    required this.title,
    required this.subtitle,
    this.wide = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _open(context, id, title),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(
              'assets/images/$id.png',
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => Container(color: AppColors.navy),
            ),
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: wide
                    ? const LinearGradient(
                  begin: AlignmentDirectional.centerStart,
                  end: AlignmentDirectional.centerEnd,
                  colors: [Color(0xDE060B13), Color(0x3D060B13)],
                )
                    : const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  stops: [0.0, 0.36, 0.57, 0.82, 1.0],
                  colors: [
                    Color(0x29060B13),
                    Color(0x26060B13),
                    Color(0xAD060B13),
                    Color(0xE0060B13),
                    Color(0xF2060B13),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(title, style: _title(16, Colors.white)),
                        Text(subtitle,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: _body(12, const Color(0xFFE5F0FF))),
                      ],
                    ),
                  ),
                  if (wide)
                    const Icon(Icons.chevron_right, color: Colors.white),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}