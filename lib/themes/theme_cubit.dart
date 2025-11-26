import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../apiservice/storage_local_source.dart';

class ThemeCubit extends Cubit<ThemeMode> {
  final StorageLocalSource storage;

  ThemeCubit(this.storage) : super(storage.getThemeIsDark()?ThemeMode.dark:ThemeMode.light);

  void loadTheme() {
    final isDark = storage.getThemeIsDark();
    emit(isDark ? ThemeMode.dark : ThemeMode.light);
  }

  void toggleTheme() {
    final newMode = state == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    storage.saveThemeIsDark(newMode == ThemeMode.dark);
    emit(newMode);
  }
}