import 'package:flutter/material.dart';
import 'dart:io';

class AddMoreDetailsState {
  final List<File> selectedImages;
  final bool isRecording;
  final bool hasAudio;
  final bool isPlaying;
  final String? recordedFilePath;
  final String note;
  final bool isSaving;

  AddMoreDetailsState({
    required this.selectedImages,
    required this.isRecording,
    required this.hasAudio,
    required this.isPlaying,
    required this.recordedFilePath,
    required this.note,
    required this.isSaving,
  });

  factory AddMoreDetailsState.initial() => AddMoreDetailsState(
        selectedImages: [],
        isRecording: false,
        hasAudio: false,
        isPlaying: false,
        recordedFilePath: null,
        note: '',
        isSaving: false,
      );

  AddMoreDetailsState copyWith({
    List<File>? selectedImages,
    bool? isRecording,
    bool? hasAudio,
    bool? isPlaying,
    String? recordedFilePath,
    String? note,
    bool? isSaving,
  }) {
    return AddMoreDetailsState(
      selectedImages: selectedImages ?? this.selectedImages,
      isRecording: isRecording ?? this.isRecording,
      hasAudio: hasAudio ?? this.hasAudio,
      isPlaying: isPlaying ?? this.isPlaying,
      recordedFilePath: recordedFilePath ?? this.recordedFilePath,
      note: note ?? this.note,
      isSaving: isSaving ?? this.isSaving,
    );
  }
}
