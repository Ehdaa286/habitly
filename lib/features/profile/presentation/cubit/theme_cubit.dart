
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'theme_state.dart';

class ThemeCubit extends Cubit<ThemeState> {
  ThemeCubit() : super(const ThemeState(isDark: false));

  Future<void> loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    final isDark = prefs.getBool('isDark') ?? false;
    emit(ThemeState(isDark: isDark));
  }

  Future<void> toggle() async {
    final prefs = await SharedPreferences.getInstance();
    final newVal = !state.isDark;
    await prefs.setBool('isDark', newVal);
    emit(ThemeState(isDark: newVal));
  }
}
