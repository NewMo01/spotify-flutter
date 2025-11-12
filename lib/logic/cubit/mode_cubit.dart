// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:flutter/material.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';

class ModeCubit extends Cubit<ThemeMode> with HydratedMixin {
  ModeCubit() : super(ThemeMode.system) {
    hydrate();
  }

  changeMode(ThemeMode mode) {
    emit(mode);
  }

  toggleMode() {
    emit(state == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark);
  }

  @override
  ThemeMode? fromJson(Map<String, dynamic> json) {
    final mode = json['mode'] as String;

    return ThemeMode.values.firstWhere((e) => e.name == mode);
  }

  @override
  Map<String, dynamic>? toJson(ThemeMode state) {
    return {'mode': state.name};
  }
}
