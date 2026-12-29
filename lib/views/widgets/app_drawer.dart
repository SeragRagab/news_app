import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_theme.dart';
import '../../l10n/app_localizations.dart';
import '../../view_models/settings_cubit.dart';
import '../news/news_screen.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final cubit = context.read<SettingsCubit>();
    final settings = context.watch<SettingsCubit>().state;
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final text = theme.colorScheme.onSurface;
    final blue = isDark ? const Color(0xFF3B82F6) : AppColors.blue;
    final grey = isDark ? const Color(0xFF95ADCC) : const Color(0xFF49607C);
    final line = isDark ? Colors.white12 : const Color(0xFFE0E3E7);

    TextStyle font(double size, Color color,
        [FontWeight weight = FontWeight.w600]) =>
        GoogleFonts.inter(fontSize: size, color: color, fontWeight: weight);

    Widget navItem(IconData icon, String label, bool active, VoidCallback tap) {
      return Material(
        color: active
            ? (isDark ? Colors.white10 : const Color(0xFFEFEFFF))
            : Colors.transparent,
        child: InkWell(
          onTap: tap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(children: [
              Icon(icon, color: blue),
              const SizedBox(width: 16),
              Text(label, style: font(14, active ? blue : text)),
            ]),
          ),
        ),
      );
    }

    Widget box(Widget child) => Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.scaffoldBackgroundColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: child,
    );

    Widget themeButton(IconData icon, bool dark) {
      final selected = settings.isDark == dark;
      return GestureDetector(
        onTap: () => cubit.setDark(dark),
        child: CircleAvatar(
          radius: 12,
          backgroundColor: selected ? AppColors.blue : Colors.transparent,
          child: Icon(icon, size: 16, color: selected ? Colors.white : grey),
        ),
      );
    }

    Widget languageButton(String code, String label) {
      final selected = settings.language == code;
      final color = selected ? Colors.white : text;
      return Expanded(
        child: GestureDetector(
          onTap: () => cubit.setLanguage(code),
          child: Container(
            height: 48,
            alignment: Alignment.center,
            color: selected ? AppColors.blue : Colors.transparent,
            child: Text(
              label,
              style: code == 'ar'
                  ? GoogleFonts.cairo(
                  fontSize: 14, fontWeight: FontWeight.w600, color: color)
                  : font(14, color),
            ),
          ),
        ),
      );
    }

    return Drawer(
      width: 312,
      backgroundColor: theme.colorScheme.surface,
      shape: const RoundedRectangleBorder(),
      child: Column(
        children: [
          Container(
            color: AppColors.navy,
            padding: EdgeInsets.fromLTRB(
                16, MediaQuery.paddingOf(context).top + 24, 16, 24),
            child: Row(children: [
              Container(
                width: 48,
                height: 48,
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Image.asset('assets/images/logo.jpeg'),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(children: [
                      Text('PulseNews',
                          style: GoogleFonts.plusJakartaSans(
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                              color: Colors.white)),
                      const SizedBox(width: 4),
                      const CircleAvatar(
                          radius: 4, backgroundColor: AppColors.orange),
                    ]),
                    Text(l.globalEditorial,
                        style: font(
                            12, const Color(0xFF95ADCC), FontWeight.w500)),
                  ],
                ),
              ),
              IconButton(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.close, color: Colors.white),
              ),
            ]),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                navItem(Icons.home_outlined, l.goHome, true,
                        () => Navigator.pop(context)),
                const SizedBox(height: 8),
                navItem(Icons.newspaper, l.allNews, false, () {
                  final navigator = Navigator.of(context);
                  navigator.pop();
                  navigator.push(MaterialPageRoute(
                    builder: (_) =>
                        NewsScreen(categoryId: 'all', title: l.allNews),
                  ));
                }),
                Divider(height: 32, color: line),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Text(l.preferences,
                      style: font(12, grey, FontWeight.w500)),
                ),
                const SizedBox(height: 16),
                box(Row(children: [
                  Icon(Icons.light_mode_outlined, size: 20, color: blue),
                  const SizedBox(width: 8),
                  Expanded(child: Text(l.themeMode, style: font(14, text))),
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.surface,
                      border: Border.all(color: line),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Row(children: [
                      themeButton(Icons.light_mode_outlined, false),
                      const SizedBox(width: 8),
                      themeButton(Icons.dark_mode_outlined, true),
                    ]),
                  ),
                ])),
                const SizedBox(height: 16),
                box(Column(children: [
                  Row(children: [
                    Icon(Icons.translate, size: 20, color: blue),
                    const SizedBox(width: 8),
                    Text(l.language, style: font(14, text)),
                  ]),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.surface,
                      border: Border.all(color: line),
                    ),
                    child: Row(children: [
                      languageButton('en', 'English'),
                      languageButton('ar', 'العربية'),
                    ]),
                  ),
                ])),
              ],
            ),
          ),
          Divider(height: 1, color: line),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('PulseNews v1.0.0',
                      style: font(12, grey, FontWeight.w500)),
                  Text('LTR • RTL Ready',
                      style: font(12, blue, FontWeight.w500)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}