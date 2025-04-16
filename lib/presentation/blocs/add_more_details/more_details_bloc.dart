import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_sound/flutter_sound.dart';
import 'package:flutter_sound/public/flutter_sound_player.dart';
import 'package:flutter_sound/public/flutter_sound_recorder.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mood_tracker/core/services/log_service.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:path_provider/path_provider.dart';
import 'more_details_event.dart';
import 'more_details_state.dart';

class AddMoreDetailsBloc extends Bloc<AddMoreDetailsEvent, AddMoreDetailsState> {
  final FlutterSoundRecorder _recorder = FlutterSoundRecorder();
  final FlutterSoundPlayer _player = FlutterSoundPlayer();
  final ImagePicker _picker = ImagePicker();

  AddMoreDetailsBloc() : super(AddMoreDetailsState.initial()) {
    on<InitRecorderEvent>(_initRecorder);
    on<StartRecordingEvent>(_startRecording);
    on<StopRecordingEvent>(_stopRecording);
    on<PlayAudioEvent>(_playAudio);
    on<DeleteAudioEvent>(_deleteAudio);
    on<PickImageEvent>(_pickImage);
    on<RemoveImageEvent>(_removeImage);
    on<UpdateNoteEvent>(_updateNote);
    on<SaveDetailsToFirestoreEvent>(_saveDetailsToFirestore);


  }

  Future<void> _initRecorder(InitRecorderEvent event, Emitter emit) async {
    await Permission.microphone.request();
    await _recorder.openRecorder();
    await _player.openPlayer();
  }

  Future<void> _startRecording(StartRecordingEvent event, Emitter emit) async {
    final tempDir = await getTemporaryDirectory();
    final path = '${tempDir.path}/temp_audio_${DateTime.now().millisecondsSinceEpoch}.aac';
    await _recorder.startRecorder(toFile: path, codec: Codec.aacADTS);
    emit(state.copyWith(isRecording: true, recordedFilePath: path));
  }

  Future<void> _stopRecording(StopRecordingEvent event, Emitter emit) async {
    await _recorder.stopRecorder();
    final file = File(state.recordedFilePath!);
    if (await file.exists() && await file.length() > 0) {
      emit(state.copyWith(isRecording: false, hasAudio: true));
    } else {
      emit(state.copyWith(isRecording: false, hasAudio: false, recordedFilePath: null));
    }
  }

  Future<void> _playAudio(PlayAudioEvent event, Emitter emit) async {
    final file = File(state.recordedFilePath!);
    if (!await file.exists() || await file.length() == 0) return;

    await _player.startPlayer(
      fromURI: state.recordedFilePath,
      codec: Codec.aacADTS,
      whenFinished: () => add(StopPlayingEvent()),
    );
    emit(state.copyWith(isPlaying: true));
  }

  void _deleteAudio(DeleteAudioEvent event, Emitter emit) async {
    final file = File(state.recordedFilePath ?? '');
    if (await file.exists()) await file.delete();
    emit(state.copyWith(recordedFilePath: null, hasAudio: false, isPlaying: false));
  }

  void _pickImage(PickImageEvent event, Emitter emit) async {
    final picked = await _picker.pickImage(source: event.source);
    if (picked != null) {
      final appDir = await getApplicationDocumentsDirectory();
      final fileName = "${DateTime.now().millisecondsSinceEpoch}.jpg";
      final savedImage = await File(picked.path).copy('${appDir.path}/$fileName');

      final updatedList = List<File>.from(state.selectedImages)..add(savedImage);
      emit(state.copyWith(selectedImages: updatedList));
    }
  }


  void _removeImage(RemoveImageEvent event, Emitter emit) {
    final updatedList = List<File>.from(state.selectedImages)..removeAt(event.index);
    emit(state.copyWith(selectedImages: updatedList));
  }

  void _updateNote(UpdateNoteEvent event, Emitter emit) {
    emit(state.copyWith(note: event.note));
  }


  Future<void> _saveDetailsToFirestore(
      SaveDetailsToFirestoreEvent event,
      Emitter<AddMoreDetailsState> emit,
      ) async {
    emit(state.copyWith(isSaving: true));

    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      emit(state.copyWith(isSaving: false));
      return;
    }

    try {
      final firestore = FirebaseFirestore.instance;
      final storage = FirebaseStorage.instance;

      String? audioUrl;
      if (state.recordedFilePath != null) {
        final audioRef = storage.ref(
          'users/${user.uid}/audio/${DateTime.now().millisecondsSinceEpoch}.aac',
        );
        await audioRef.putFile(File(state.recordedFilePath!));
        audioUrl = await audioRef.getDownloadURL();
      }

      List<String> imageUrls = [];
      for (var image in state.selectedImages) {
        final imageRef = storage.ref(
          'users/${user.uid}/images/${DateTime.now().millisecondsSinceEpoch}.jpg',
        );
        await imageRef.putFile(image);
        final url = await imageRef.getDownloadURL();
        imageUrls.add(url);
        await Future.delayed(const Duration(milliseconds: 100));
      }

      await firestore
          .collection('users')
          .doc(user.uid)
          .collection('daily_activity')
          .add({
        'note': state.note,
        'audioUrl': audioUrl,
        'images': imageUrls,
        'timestamp': FieldValue.serverTimestamp(),
      });

      emit(state.copyWith(isSaving: false));
    } catch (e) {
      LogService.e(" Error while saving to Firestore: $e");
      emit(state.copyWith(isSaving: false));
    }
  }



}
