import 'package:edu_hub/core/constants/helpers.dart';
import 'package:edu_hub/core/services/locale_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AppPreferencesState {
  const AppPreferencesState({required this.locale, required this.isLoading});

  final String locale;
  final bool isLoading;

  AppPreferencesState copyWith({String? locale, bool? isLoading}) {
    return AppPreferencesState(
      locale: locale ?? this.locale,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

class AppPreferencesCubit extends Cubit<AppPreferencesState> {
  AppPreferencesCubit(this._localeService)
    : super(
        AppPreferencesState(
          locale: _localeService.getSavedLocale(),
          isLoading: true,
        ),
      );

  final LocaleService _localeService;

  Future<void> loadLocale() async {
    emit(state.copyWith(isLoading: true));
    final String locale = _localeService.getSavedLocale();
    kLocale = locale;
    emit(state.copyWith(locale: locale, isLoading: false));
  }

  Future<void> toggleLocale() async {
    final String nextLocale = state.locale == kEngLocale
        ? kArabicLocale
        : kEngLocale;
    await _localeService.saveLocale(nextLocale);
    kLocale = nextLocale;
    emit(state.copyWith(locale: nextLocale, isLoading: false));
  }
}
