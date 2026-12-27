import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OnboardingCubit extends Cubit<int> {
  OnboardingCubit() : super(0);

  void changePage(int index) => emit(index);
}

class SettingsState {
  final bool isDark;
  final String language;
  const SettingsState(this.isDark, this.language);
}

class SettingsCubit extends Cubit<SettingsState> {
  final SharedPreferences prefs;

  SettingsCubit(this.prefs)
      : super(SettingsState(
    prefs.getBool('is_dark') ?? false,
    prefs.getString('language') ?? 'en',
  ));

  void setDark(bool value) {
    prefs.setBool('is_dark', value);
    emit(SettingsState(value, state.language));
  }

  void setLanguage(String code) {
    prefs.setString('language', code);
    emit(SettingsState(state.isDark, code));
  }
}