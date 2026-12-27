import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../l10n/app_localizations.dart';
import '../../view_models/settings_cubit.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final cubit = context.read<SettingsCubit>();
    final settings = context.watch<SettingsCubit>().state;

    return Drawer(
      child: SafeArea(
        child: Column(
          children: [
            const ListTile(
              title: Text('PulseNews',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.home_outlined),
              title: Text(l.goHome),
              onTap: () => Navigator.pop(context),
            ),
            SwitchListTile(
              secondary: const Icon(Icons.dark_mode_outlined),
              title: Text(l.darkMode),
              value: settings.isDark,
              onChanged: cubit.setDark,
            ),
            ListTile(
              leading: const Icon(Icons.translate),
              title: Text(l.language),
            ),
            SegmentedButton<String>(
              segments: const [
                ButtonSegment(value: 'en', label: Text('English')),
                ButtonSegment(value: 'ar', label: Text('العربية')),
              ],
              selected: {settings.language},
              onSelectionChanged: (s) => cubit.setLanguage(s.first),
            ),
          ],
        ),
      ),
    );
  }
}