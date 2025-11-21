import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../constants/app_constants.dart';

/// Theme Cubit
/// Manages theme mode (light/dark)
class ThemeCubit extends Cubit<ThemeMode> {
  final SharedPreferences _prefs;

  ThemeCubit(this._prefs) : super(ThemeMode.dark) {
    _loadThemeMode();
  }

  Future<void> _loadThemeMode() async {
    final themeModeString = _prefs.getString(AppConstants.keyThemeMode);
    if (themeModeString != null) {
      emit(ThemeMode.values.firstWhere(
        (mode) => mode.toString() == themeModeString,
        orElse: () => ThemeMode.dark,
      ));
    }
  }

  Future<void> toggleTheme() async {
    final newMode = state == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    await _prefs.setString(AppConstants.keyThemeMode, newMode.toString());
    emit(newMode);
  }

  Future<void> setTheme(ThemeMode mode) async {
    await _prefs.setString(AppConstants.keyThemeMode, mode.toString());
    emit(mode);
  }

  bool get isDarkMode => state == ThemeMode.dark;
}

