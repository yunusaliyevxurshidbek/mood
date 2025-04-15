import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:formz/formz.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';
import 'package:mood_tracker/presentation/blocs/add_more_details/more_details_bloc.dart';
import 'package:mood_tracker/presentation/blocs/add_more_details/more_details_event.dart';
import 'package:mood_tracker/presentation/blocs/add_more_details/more_details_state.dart';


class AddMoreDetails extends StatelessWidget {
  const AddMoreDetails({super.key});

  @override
  Widget build(BuildContext context) {
    final textController = TextEditingController();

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
      body: BlocListener<AddMoreDetailsBloc,AddMoreDetailsState>(
        listener: (context,state) {
          if(state.status.isSuccess) {
            context.pop(context);

          } else if (state.status.isFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Failed to save details')),
            );
          }
        },
        child: Stack(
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
                          controller: textController,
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
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Voice Memo",
                        style: GoogleFonts.urbanist(
                          color: context.colors.scrim,
                          fontWeight: FontWeight.w600,
                          fontSize: 18.sp,
                        ),
                      ),
                      const SizedBox(height: 10),
                      BlocBuilder<AddMoreDetailsBloc, AddMoreDetailsState>(
                        builder: (context, state) {
                          if (state.hasAudio || state.isRecording) {
                            return Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: Colors.grey.shade200,
                                borderRadius: BorderRadius.circular(10.r),
                              ),
                              child: Row(
                                children: [
                                  IconButton(
                                    icon: Icon(state.isPlaying
                                        ? Icons.stop
                                        : Icons.play_arrow),
                                    onPressed: state.hasAudio && !state.isRecording
                                        ? () => context
                                        .read<AddMoreDetailsBloc>()
                                        .add( PlayAudioEvent())
                                        : null,
                                  ),
                                  Expanded(
                                    child: Text(
                                      state.isRecording
                                          ? "Recording in progress..."
                                          : state.isPlaying
                                          ? "Playing..."
                                          : "Voice memo recorded",
                                      style: GoogleFonts.urbanist(),
                                    ),
                                  ),
                                  if (state.hasAudio && !state.isRecording)
                                    IconButton(
                                      icon: const Icon(Icons.close, color: Colors.red),
                                      onPressed: () => context
                                          .read<AddMoreDetailsBloc>()
                                          .add( DeleteRecordingEvent()),
                                      tooltip: 'Delete recording',
                                    ),
                                ],
                              ),
                            );
                          }
                          return const SizedBox();
                        },
                      ),
                      const SizedBox(height: 10),
                      BlocBuilder<AddMoreDetailsBloc, AddMoreDetailsState>(
                        builder: (context, state) {
                          return InkWell(
                            borderRadius: BorderRadius.circular(8.r),
                            onTap: () async {
                              if (state.isRecording) {
                                context
                                    .read<AddMoreDetailsBloc>()
                                    .add( StopRecordingEvent());
                              } else {
                                context
                                    .read<AddMoreDetailsBloc>()
                                    .add( InitRecorderEvent());
                                context
                                    .read<AddMoreDetailsBloc>()
                                    .add( StartRecordingEvent());
                              }
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8.r),
                                color: context.colors.onSecondary,
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    state.isRecording ? Icons.stop : Icons.mic,
                                    color: state.isRecording
                                        ? context.colors.error
                                        : context.colors.primary,
                                  ),
                                  const SizedBox(width: 10),
                                  Text(
                                    state.isRecording ? "Stop Recording" : "Tap to Record",
                                    style: GoogleFonts.urbanist(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 16.sp,
                                      color: context.colors.scrim,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),


                  // picked_image:
                  BlocBuilder<AddMoreDetailsBloc, AddMoreDetailsState>(
                    builder: (context, state) {
                      if (state.selectedImage != null) {
                        return Stack(
                          clipBehavior: Clip.none,
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8.r),
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(8.r),
                                child: Image.file(
                                  state.selectedImage!,
                                  height: 70,
                                  width: 70,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            Positioned(
                              right: -6,
                              top: -6,
                              child: GestureDetector(
                                onTap: () => context
                                    .read<AddMoreDetailsBloc>()
                                    .add(RemoveImageEvent()),
                                child: Container(
                                  width: 20,
                                  height: 20,
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    color: context.colors.error,
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(
                                    Icons.close,
                                    size: 14,
                                    color: context.colors.onPrimary,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        );
                      }
                      return const SizedBox();
                    },
                  ),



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
                              onTap: () => context.read<AddMoreDetailsBloc>().add(PickImageFromCameraEvent()),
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
                              onTap: () => context.read<AddMoreDetailsBloc>().add(PickImageFromGalleryEvent()),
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
                child: BlocBuilder<AddMoreDetailsBloc, AddMoreDetailsState>(
                  builder: (context, state) {
                    return GestureDetector(
                      onTap: () {
                        if (state.status.isInProgress) return;
                        context.read<AddMoreDetailsBloc>().add(
                          SaveDetailsEvent(textController.text.trim()),
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 30),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(1000),
                          color: state.status.isInProgress
                              ? context.colors.primary.withOpacity(0.5)
                              : context.colors.primary,
                        ),
                        child: state.status.isInProgress
                            ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2,
                          ),
                        )
                            : Text(
                          "Save",
                          style: GoogleFonts.urbanist(
                            fontWeight: FontWeight.w700,
                            color: context.colors.onPrimary,
                            fontSize: 14.sp,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),

          ],
        ),
      ),
    );
  }
}
