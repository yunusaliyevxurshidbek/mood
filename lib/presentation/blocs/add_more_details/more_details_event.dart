import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

abstract class AddMoreDetailsEvent {}

class InitRecorderEvent extends AddMoreDetailsEvent {}

class StartRecordingEvent extends AddMoreDetailsEvent {}

class StopRecordingEvent extends AddMoreDetailsEvent {}

class PlayAudioEvent extends AddMoreDetailsEvent {}

class DeleteAudioEvent extends AddMoreDetailsEvent {}

class StopPlayingEvent extends AddMoreDetailsEvent {}

class SaveDetailsToFirestoreEvent extends AddMoreDetailsEvent {}

class PickImageEvent extends AddMoreDetailsEvent {
  final ImageSource source;
  PickImageEvent(this.source);
}

class RemoveImageEvent extends AddMoreDetailsEvent {
  final int index;
  RemoveImageEvent(this.index);
}

class UpdateNoteEvent extends AddMoreDetailsEvent {
  final String note;
  UpdateNoteEvent(this.note);
}
