import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mood_tracker/app/ringtone/ringtone_state.dart';

import '../../models/ringtone_model.dart';


class RingtoneCubit extends Cubit<RingtoneState> {
  RingtoneCubit() : super(RingtoneInitial());

  void selectedRingtone(Ringtone ringtone) {
    emit(RingtoneSelected(ringtone));
  }
}