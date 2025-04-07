import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ThemeCubit extends Cubit<Brightness> with WidgetsBindingObserver {
  ThemeCubit() : super(WidgetsBinding.instance.platformDispatcher.platformBrightness) {
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangePlatformBrightness() {
    emit(WidgetsBinding.instance.platformDispatcher.platformBrightness);
    print("Theme changed to: ${state == Brightness.dark ? 'Dark' : 'Light'}");
  }

  @override
  Future<void> close() {
    WidgetsBinding.instance.removeObserver(this);
    return super.close();
  }
}