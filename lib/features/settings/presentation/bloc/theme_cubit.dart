import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/storage_keys.dart';
import '../../../../core/storage/local_storage.dart';

class ThemeCubit extends Cubit<ThemeMode> {
  final LocalStorage localStorage;

  ThemeCubit({required this.localStorage}) : super(ThemeMode.light) {
    _loadTheme();
  }

  void _loadTheme() {
    final isDark = localStorage.getBool(StorageKeys.isDarkMode);
    if (isDark != null) {
      emit(isDark ? ThemeMode.dark : ThemeMode.light);
    } else {
      emit(ThemeMode.light);
    }
  }

  Future<void> toggleTheme() async {
    if (state == ThemeMode.light) {
      await localStorage.setBool(StorageKeys.isDarkMode, true);
      emit(ThemeMode.dark);
    } else {
      await localStorage.setBool(StorageKeys.isDarkMode, false);
      emit(ThemeMode.light);
    }
  }
}
