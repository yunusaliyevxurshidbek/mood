import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_sound/flutter_sound.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';
import 'package:permission_handler/permission_handler.dart';
import '../../../core/services/log_service.dart';
import 'package:path_provider/path_provider.dart';



class AddMoreDetails extends StatefulWidget {
  const AddMoreDetails({super.key});

  @override
  State<AddMoreDetails> createState() => _AddMoreDetailsState();
}

class _AddMoreDetailsState extends State<AddMoreDetails> {
  final List<File> _selectedImages = [];
  final ImagePicker _picker = ImagePicker();

  final FlutterSoundRecorder _recorder = FlutterSoundRecorder();
  final FlutterSoundPlayer _player = FlutterSoundPlayer();

  bool isRecording = false;
  bool hasAudio = false;
  bool isPlaying = false;
  String? recordedFilePath;

  Future<void> initRecorder() async {
    await Permission.microphone.request();
    await _recorder.openRecorder();
    await _player.openPlayer();
  }

  Future<void> startRecording() async {
    try {
      final tempDir = await getTemporaryDirectory();
      recordedFilePath = '${tempDir.path}/temp_audio_${DateTime.now().millisecondsSinceEpoch}.aac';

      await _recorder.startRecorder(
        toFile: recordedFilePath,
        codec: Codec.aacADTS,
      );
      isRecording = true;
    } catch (e) {
      debugPrint('Recording error: $e');
      isRecording = false;
    }
  }

  Future<void> stopRecording() async {
    try {
      await _recorder.stopRecorder();
      isRecording = false;
      hasAudio = true;

      // Verify the file was actually created
      if (recordedFilePath != null) {
        final file = File(recordedFilePath!);
        if (await file.exists()) {
          debugPrint('Recording saved: ${file.path}, size: ${await file.length()} bytes');
        } else {
          debugPrint('Recording file not found!');
          hasAudio = false;
        }
      }
    } catch (e) {
      debugPrint('Stop recording error: $e');
      hasAudio = false;
    }
  }

  Future<void> playAudio() async {
    if (recordedFilePath == null || !hasAudio) return;

    try {
      // Check if file exists
      final file = File(recordedFilePath!);
      if (!await file.exists()) {
        LogService.i('Playback error: File not found');
        return;
      }

      // Check file size
      final fileSize = await file.length();
      if (fileSize == 0) {
        LogService.i('Playback error: File is empty');
        return;
      }

      if (isPlaying) {
        await _player.stopPlayer();
      }

      isPlaying = true;
      await _player.startPlayer(
        fromURI: recordedFilePath,
        codec: Codec.aacADTS,
        whenFinished: () {
          LogService.i("Playback finished");
          isPlaying = false;
          setState(() {});
        },
      );
      setState(() {});
    } catch (e) {
      LogService.e('Playback error: $e');
      isPlaying = false;
      setState(() {});
    }
  }

  Future<void> deleteRecording() async {
    try {
      if (recordedFilePath != null) {
        final file = File(recordedFilePath!);
        if (await file.exists()) {
          await file.delete();
        }
      }
      setState(() {
        recordedFilePath = null;
        hasAudio = false;
        isPlaying = false;
      });
    } catch (e) {
      LogService.i('Error deleting recording: $e');
    }
  }

  Future<void> _pickImage(ImageSource source) async {
    final pickedFile = await _picker.pickImage(source: source);

    if (pickedFile != null) {
      setState(() {
        _selectedImages.add(File(pickedFile.path));
      });
    }
  }

  void _removeImage(int index) {
    setState(() {
      _selectedImages.removeAt(index);
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.onPrimary,
      appBar: AppBar(
        backgroundColor: context.colors.onPrimary,
        surfaceTintColor: context.colors.onPrimary,
        leading: Padding(
          padding: const EdgeInsets.all(20),
          child: InkWell(
            borderRadius: BorderRadius.circular(100),
            onTap: (){
              context.pop(context);
            },
            child: SvgPicture.asset(
              "assets/icons/remove.svg",
            ),
          ),
        ),
      ),
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24,vertical: 8),
            child: Column(
              spacing: 20,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text("Add more details",style: GoogleFonts.urbanist(
                  fontSize: 25.sp,
                  fontWeight: FontWeight.w700,
                  color: context.colors.scrim,
                ),),

                // quick_note_field:
                Column(
                  spacing: 10,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Quick note",
                      style: GoogleFonts.urbanist(
                        color: context.colors.scrim,
                        fontWeight: FontWeight.w600,
                        fontSize: 18.sp,
                      ),
                    ),
                    Container(
                      constraints: const BoxConstraints(
                        minHeight: 80,
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10.r),
                        color: context.colors.onSecondary,
                      ),
                      child: TextField(
                        minLines: 1,
                        maxLines: 10,
                        keyboardType: TextInputType.multiline,
                        decoration: InputDecoration(
                          hintText: "Add your note...",
                          hintStyle: GoogleFonts.urbanist(
                            color: context.colors.component,
                            fontWeight: FontWeight.w400,
                            fontSize: 15.sp,
                          ),
                          border: InputBorder.none,
                          isCollapsed: true,
                        ),
                      ),
                    ),
                  ],
                ),


                // voice_memo:
                Column(
                  spacing: 10,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Voice Memo", style: GoogleFonts.urbanist(
                      color: context.colors.scrim,
                      fontWeight: FontWeight.w600,
                      fontSize: 18.sp,
                    )),

                    if (hasAudio)
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade200,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          children: [
                            IconButton(
                              icon: Icon(isPlaying ? Icons.stop : Icons.play_arrow),
                              onPressed: playAudio,
                            ),
                            Expanded(
                              child: Text(
                                isPlaying ? "Playing..." : "Play recording",
                                style: GoogleFonts.urbanist(),
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.close, color: Colors.red),
                              onPressed: deleteRecording,
                              tooltip: 'Delete recording',
                            ),
                          ],
                        ),
                      ),

                    InkWell(
                      borderRadius: BorderRadius.circular(8.r),
                      onTap: () async {
                        if (!isRecording) {
                          await initRecorder();
                          await startRecording();
                        } else {
                          await stopRecording();
                        }
                        setState(() {});
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8.r),
                          color: context.colors.onSecondary,
                        ),
                        child: Row(
                          spacing: 10,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SvgPicture.asset(
                              "assets/icons/microphone.svg",
                              color: isRecording
                                  ? context.colors.error
                                  : context.colors.primary,
                            ),
                            Text(
                              isRecording ? "Recording..." : "Tap to Record",
                              style: GoogleFonts.urbanist(
                                fontWeight: FontWeight.w600,
                                fontSize: 16.sp,
                                color: context.colors.scrim,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),

                _selectedImages.isNotEmpty
                    ? GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4,
                    crossAxisSpacing: 8,
                    mainAxisSpacing: 8,
                  ),
                  itemCount: _selectedImages.length,
                  itemBuilder: (context, index) {
                    return Stack(
                      clipBehavior: Clip.none,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.file(
                            _selectedImages[index],
                            height: 70,
                            width: 70,
                            fit: BoxFit.cover,
                          ),
                        ),
                        Positioned(
                          right: -6,
                          top: -6,
                          child: GestureDetector(
                            onTap: () => _removeImage(index),
                            child: Container(
                              padding: const EdgeInsets.all(2),
                              decoration: BoxDecoration(
                                color: Theme.of(context).colorScheme.error,
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                Icons.close,
                                size: 16,
                                color: Theme.of(context).colorScheme.onPrimary,
                              ),
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                )
                    : const SizedBox(),


                // photo:
                Column(
                  spacing: 10,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Photo",style: GoogleFonts.urbanist(
                      color: context.colors.scrim,
                      fontWeight: FontWeight.w600,
                      fontSize: 18.sp,
                    ),),
                    Row(
                      spacing: 10,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [

                        // camera_part:
                        Expanded(
                          child: InkWell(
                            borderRadius: BorderRadius.circular(8.r),
                            onTap: (){
                              _pickImage(ImageSource.camera);
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 16),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8.r),
                                color: context.colors.onSecondary,
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                spacing: 10,
                                children: [
                                  SvgPicture.asset(
                                    "assets/icons/camera.svg",
                                  ),
                                  Text("Camera",style: GoogleFonts.urbanist(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 16.sp,
                                      color: context.colors.scrim
                                  ),),

                                ],
                              ) ,
                            ),
                          ),
                        ),

                        // gallery_part:
                        Expanded(
                          child: InkWell(
                            borderRadius: BorderRadius.circular(8.r),
                            onTap: (){
                              _pickImage(ImageSource.gallery);
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 16),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8.r),
                                color: context.colors.onSecondary,
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                spacing: 10,
                                children: [
                                  SvgPicture.asset(
                                    "assets/icons/gallery.svg",
                                  ),
                                  Text("Gallery",style: GoogleFonts.urbanist(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 16.sp,
                                      color: context.colors.scrim
                                  ),),

                                ],
                              ) ,
                            ),
                          ),
                        ),
                      ],
                    ),

                  ],
                ),

              ],
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              color: context.colors.onPrimary,
              child: GestureDetector(
                onTap: () {
                  // TODO:
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 30),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(1000),
                    color: context.colors.primary,
                  ),
                  child: Text(
                    "Save",
                    style: GoogleFonts.urbanist(
                      fontWeight: FontWeight.w700,
                      color: context.colors.onPrimary,
                      fontSize: 14.sp,
                    ),
                  ),
                ),
              ),
            ),
          ),

        ],
      ),
    );
  }
}