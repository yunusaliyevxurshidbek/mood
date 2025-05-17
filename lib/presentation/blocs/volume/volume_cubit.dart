import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class VolumeCubit extends Cubit<double> {
  VolumeCubit() : super(0.5);

  void setVolume(double volume) {
    emit(volume);
  }
}
