
import 'package:equatable/equatable.dart';

abstract class AddMoreDetailsEvent extends Equatable {
  const AddMoreDetailsEvent();

  @override
  List<Object?> get props => [];
}

class InitRecorderEvent extends AddMoreDetailsEvent {}

class StartRecordingEvent extends AddMoreDetailsEvent {}

class StopRecordingEvent extends AddMoreDetailsEvent {}

class PlayAudioEvent extends AddMoreDetailsEvent {}

class DeleteRecordingEvent extends AddMoreDetailsEvent {}

class PickImageFromGalleryEvent extends AddMoreDetailsEvent {}

class PickImageFromCameraEvent extends AddMoreDetailsEvent {}

class RemoveImageEvent extends AddMoreDetailsEvent {}

class SaveDetailsEvent extends AddMoreDetailsEvent {
  final String note;

  const SaveDetailsEvent(this.note);

  @override
  List<Object?> get props => [note];
}