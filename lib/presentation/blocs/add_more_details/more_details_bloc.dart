import 'dart:io';
import 'package:bloc/bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_sound/flutter_sound.dart';
import 'package:formz/formz.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mood_tracker/core/services/log_service.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'more_details_event.dart';
import 'more_details_state.dart';



class AddMoreDetailsBloc extends Bloc<AddMoreDetailsEvent, AddMoreDetailsState> {
  final FlutterSoundRecorder _recorder = FlutterSoundRecorder();
  final FlutterSoundPlayer _player = FlutterSoundPlayer();
  final FirebaseStorage storage = FirebaseStorage.instance;
  final currentUser = FirebaseAuth.instance.currentUser;


  AddMoreDetailsBloc() : super(const AddMoreDetailsState()) {
    on<InitRecorderEvent>(_onInitRecorder);
    on<StartRecordingEvent>(_onStartRecording);
    on<StopRecordingEvent>(_onStopRecording);
    on<PlayAudioEvent>(_onPlayAudio);
    on<DeleteRecordingEvent>(_onDeleteRecording);
    on<PickImageFromGalleryEvent>(_onPickImageFromGallery);
    on<PickImageFromCameraEvent>(_onPickImageFromCamera);
    on<SaveDetailsEvent>(_onSaveDetails);
    on<RemoveImageEvent>(_onRemoveImage);

  }

  Future<void> _onRemoveImage(
      RemoveImageEvent event,
      Emitter<AddMoreDetailsState> emit,
      ) async {
    try {
      if (state.selectedImage != null) {
        final file = File(state.selectedImage!.path);
        if (await file.exists()) {
          await file.delete();
        }
      }
      emit(state.copyWith(selectedImage: null));
    } catch (e) {
      emit(state.copyWith(selectedImage: null));
    }
  }


  Future<void> _onInitRecorder(
      InitRecorderEvent event,
      Emitter<AddMoreDetailsState> emit,
      ) async {
    await Permission.microphone.request();
    await _recorder.openRecorder();
    await _player.openPlayer();
  }

  Future<void> _onStartRecording(
      StartRecordingEvent event,
      Emitter<AddMoreDetailsState> emit,
      ) async {
    try {
      final tempDir = await getTemporaryDirectory();
      final recordedFilePath =
          '${tempDir.path}/temp_audio_${DateTime.now().millisecondsSinceEpoch}.aac';

      await _recorder.startRecorder(
        toFile: recordedFilePath,
        codec: Codec.aacADTS,
      );
      emit(state.copyWith(
        isRecording: true,
        recordedFilePath: recordedFilePath,
        hasAudio: false,
      ));
    } catch (e) {
      debugPrint('Recording error: $e');
      emit(state.copyWith(isRecording: false));
    }
  }

  Future<void> _onStopRecording(
      StopRecordingEvent event,
      Emitter<AddMoreDetailsState> emit,
      ) async {
    try {
      await _recorder.stopRecorder();

      if (state.recordedFilePath != null) {
        final file = File(state.recordedFilePath!);
        final exists = await file.exists();
        final hasAudio = exists && (await file.length()) > 0;

        emit(state.copyWith(
          isRecording: false,
          hasAudio: hasAudio,
        ));

        debugPrint('Recording ${hasAudio ? 'saved' : 'failed'}');
      } else {
        emit(state.copyWith(isRecording: false, hasAudio: false));
      }
    } catch (e) {
      debugPrint('Stop recording error: $e');
      emit(state.copyWith(isRecording: false, hasAudio: false));
    }
  }

  Future<void> _onPlayAudio(
      PlayAudioEvent event,
      Emitter<AddMoreDetailsState> emit,
      ) async {
    if (state.recordedFilePath == null || !state.hasAudio) return;

    try {
      final file = File(state.recordedFilePath!);
      if (!await file.exists()) {
        debugPrint('Playback error: File not found');
        return;
      }

      // Check file size
      final fileSize = await file.length();
      if (fileSize == 0) {
        debugPrint('Playback error: File is empty');
        return;
      }

      if (state.isPlaying) {
        await _player.stopPlayer();
        emit(state.copyWith(isPlaying: false));
      } else {
        emit(state.copyWith(isPlaying: true));
        await _player.startPlayer(
          fromURI: state.recordedFilePath,
          codec: Codec.aacADTS,
          whenFinished: () {
            add( PlayAudioEvent());
          },
        );
      }
    } catch (e) {
      debugPrint('Playback error: $e');
      emit(state.copyWith(isPlaying: false));
    }
  }

  Future<void> _onDeleteRecording(
      DeleteRecordingEvent event,
      Emitter<AddMoreDetailsState> emit,
      ) async {
    try {
      if (state.recordedFilePath != null) {
        final file = File(state.recordedFilePath!);
        if (await file.exists()) {
          await file.delete();
        }
      }
      emit(state.copyWith(
        recordedFilePath: null,
        hasAudio: false,
        isPlaying: false,
      ));
    } catch (e) {
      debugPrint('Error deleting recording: $e');
    }
  }

  Future<void> _onPickImageFromGallery(
      PickImageFromGalleryEvent event,
      Emitter<AddMoreDetailsState> emit,
      ) async {
    final returnedImage = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (returnedImage != null) {
      emit(state.copyWith(selectedImage: File(returnedImage.path)));
    }
  }

  Future<void> _onPickImageFromCamera(
      PickImageFromCameraEvent event,
      Emitter<AddMoreDetailsState> emit,
      ) async {
    final returnedImage = await ImagePicker().pickImage(source: ImageSource.camera);
    if (returnedImage != null) {
      emit(state.copyWith(selectedImage: File(returnedImage.path)));
    }
  }

  Future<String?> _uploadImage(File imageFile) async {
    try {
      final ref = FirebaseStorage.instance
          .ref()
          .child('user_uploads/images/${DateTime.now().millisecondsSinceEpoch}.jpg');

      final uploadTask = ref.putFile(
        imageFile,
        SettableMetadata(
          contentType: 'image/jpeg',
          customMetadata: {'uploaded_by': FirebaseAuth.instance.currentUser?.uid ?? 'unknown'},
        ),
      );

      final snapshot = await uploadTask;
      if (snapshot.bytesTransferred != snapshot.totalBytes) {
        throw Exception('Incomplete upload');
      }

      return await ref.getDownloadURL();
    } catch (e) {
      debugPrint("Image upload error: $e");
      rethrow;
    }
  }

  Future<String?> _uploadAudio(File audioFile) async {
    try {
      final ref = FirebaseStorage.instance
          .ref()
          .child('user_uploads/audio/${DateTime.now().millisecondsSinceEpoch}.aac');

      final uploadTask = ref.putFile(
        audioFile,
        SettableMetadata(
          contentType: 'audio/aac',
          customMetadata: {'uploaded_by': FirebaseAuth.instance.currentUser?.uid ?? 'unknown'},
        ),
      );

      final snapshot = await uploadTask;
      if (snapshot.bytesTransferred != snapshot.totalBytes) {
        throw Exception('Incomplete upload');
      }

      return await ref.getDownloadURL();
    } catch (e) {
      debugPrint("Audio upload error: $e");
      rethrow;
    }
  }

  Future<void> _onSaveDetails(
      SaveDetailsEvent event,
      Emitter<AddMoreDetailsState> emit,
      ) async {
    if (event.note.isEmpty &&
        state.selectedImage == null &&
        state.recordedFilePath == null) {
      emit(state.copyWith(status: FormzSubmissionStatus.failure));
      return;
    }

    emit(state.copyWith(status: FormzSubmissionStatus.inProgress));

    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) throw Exception("User not logged in");

      final uploadTasks = <Future>[];
      String? imageUrl;
      String? audioUrl;

      if (state.selectedImage != null) {
        uploadTasks.add(_uploadImage(state.selectedImage!).then((url) => imageUrl = url));
      }

      if (state.recordedFilePath != null) {
        final audioFile = File(state.recordedFilePath!);
        if (await audioFile.exists()) {
          uploadTasks.add(_uploadAudio(audioFile).then((url) => audioUrl = url));
        }
      }

      await Future.wait(uploadTasks);

      final activityData = {
        'note': event.note,
        'image_url': imageUrl,
        'audio_url': audioUrl,
        'created_at': FieldValue.serverTimestamp(),
        'user_id': user.uid,
        'status': 'active',
      };

      await FirebaseFirestore.instance.runTransaction((transaction) async {
        final userDoc = FirebaseFirestore.instance
            .collection('users')
            .doc(user.uid);

        final dailyActivityRef = userDoc.collection('daily_activity');

        await dailyActivityRef.add(activityData);

        transaction.update(userDoc, {
          'last_activity': FieldValue.serverTimestamp(),
        });
      });

      await _cleanUpResources();

      emit(state.copyWith(status: FormzSubmissionStatus.success));
    } catch (e, stackTrace) {
      debugPrint('Error saving details: $e\n$stackTrace');
      emit(state.copyWith(status: FormzSubmissionStatus.failure));
    }
  }

  Future<void> _cleanUpResources() async {
    try {
      if (state.selectedImage != null) {
        await state.selectedImage!.delete();
      }

      if (state.recordedFilePath != null) {
        final audioFile = File(state.recordedFilePath!);
        if (await audioFile.exists()) {
          await audioFile.delete();
        }
      }
    } catch (e) {
      debugPrint('Error cleaning up files: $e');
    }
  }


  @override
  Future<void> close() {
    _recorder.closeRecorder();
    _player.closePlayer();
    return super.close();
  }
}