import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/models/device_model.dart';
import '../../../data/repositories/device_repository.dart';

part 'device_event.dart';
part 'device_state.dart';

class DeviceBloc extends Bloc<DeviceEvent, DeviceState> {
  final DeviceRepository deviceRepository;

  DeviceBloc(this.deviceRepository) : super(DeviceLoading()) {
    on<LoadDevicesEvent>((event, emit) async {
      emit(DeviceLoading());
      try {
        final devices = await deviceRepository.fetchDevices();
        emit(DeviceLoaded(devices: devices));
      } catch (e) {
        emit(DeviceError(message: e.toString()));
      }
    });
  }
}
