part of 'device_bloc.dart';

abstract class DeviceState {}

class DeviceLoading extends DeviceState {}

class DeviceLoaded extends DeviceState {
  final List<DeviceModel> devices;

  DeviceLoaded({required this.devices});
}

class DeviceError extends DeviceState {
  final String message;

  DeviceError({required this.message});
}
