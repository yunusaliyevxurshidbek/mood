import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mood_tracker/presentation/blocs/ringtone/ringtone_state.dart';

import '../../../data/models/ringtone_model.dart';

class RingtoneCubit extends Cubit<RingtoneState> {
  RingtoneCubit() : super(RingtoneInitial());

  void selectedRingtone(Ringtone ringtone) {
    emit(RingtoneSelected(ringtone));
  }
}
