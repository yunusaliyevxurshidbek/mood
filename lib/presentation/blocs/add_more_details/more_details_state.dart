import 'dart:io';
import 'package:equatable/equatable.dart';
import 'package:formz/formz.dart';

class AddMoreDetailsState extends Equatable {
  final File? selectedImage;
  final bool isRecording;
  final bool hasAudio;
  final bool isPlaying;
  final String? recordedFilePath;
  final String? note;
  final FormzSubmissionStatus status;

  const AddMoreDetailsState({
    this.selectedImage,
    this.isRecording = false,
    this.hasAudio = false,
    this.isPlaying = false,
    this.recordedFilePath,
    this.note,
    this.status = FormzSubmissionStatus.initial,
  });

  AddMoreDetailsState copyWith({
    File? selectedImage,
    bool? isRecording,
    bool? hasAudio,
    bool? isPlaying,
    String? recordedFilePath,
    String? note,
    FormzSubmissionStatus? status,
  }) {
    return AddMoreDetailsState(
      selectedImage: selectedImage ?? this.selectedImage,
      isRecording: isRecording ?? this.isRecording,
      hasAudio: hasAudio ?? this.hasAudio,
      isPlaying: isPlaying ?? this.isPlaying,
      recordedFilePath: recordedFilePath ?? this.recordedFilePath,
      note: note ?? this.note,
      status: status ?? this.status,
    );
  }

  @override
  List<Object?> get props => [
    selectedImage,
    isRecording,
    hasAudio,
    isPlaying,
    recordedFilePath,
    note,
    status,
  ];
}