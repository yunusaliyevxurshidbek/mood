import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';
import '../../blocs/add_more_details/more_details_bloc.dart';
import '../../blocs/add_more_details/more_details_event.dart';
import '../../blocs/add_more_details/more_details_state.dart';

class AddMoreDetailsView extends StatefulWidget {
  AddMoreDetailsView({super.key});

  @override
  State<AddMoreDetailsView> createState() => _AddMoreDetailsViewState();
}

class _AddMoreDetailsViewState extends State<AddMoreDetailsView> {
  bool isSaving = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      behavior: HitTestBehavior.translucent,
      child: Scaffold(
        backgroundColor: context.colors.onPrimary,
        appBar: AppBar(
          backgroundColor: context.colors.onPrimary,
          surfaceTintColor: context.colors.onPrimary,
          leading: Padding(
            padding: const EdgeInsets.all(20),
            child: InkWell(
              borderRadius: BorderRadius.circular(100),
              onTap: () {
                context.pop(context);
              },
              child: SvgPicture.asset(
                "assets/icons/remove.svg",
              ),
            ),
          ),
        ),
        body: BlocBuilder<AddMoreDetailsBloc, AddMoreDetailsState>(
          builder: (context, state) {
            final bloc = context.read<AddMoreDetailsBloc>();
            return Padding(
              padding: const EdgeInsetsDirectional.symmetric(
                  horizontal: 24, vertical: 8),
              child: Column(
                spacing: 20,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    "Add more details",
                    style: GoogleFonts.urbanist(
                      fontSize: 25.sp,
                      fontWeight: FontWeight.w700,
                      color: context.colors.scrim,
                    ),
                  ),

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
                        padding: const EdgeInsetsDirectional.symmetric(
                            horizontal: 20, vertical: 16),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10.r),
                          color: context.colors.onSecondary,
                        ),
                        child: TextField(
                          minLines: 1,
                          maxLines: 10,
                          keyboardType: TextInputType.multiline,
                          onChanged: (text) => bloc.add(UpdateNoteEvent(text)),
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
                      Text("Voice Memo",
                          style: GoogleFonts.urbanist(
                            color: context.colors.scrim,
                            fontWeight: FontWeight.w600,
                            fontSize: 18.sp,
                          )),
                      if (state.hasAudio)
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.grey.shade200,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Row(
                            children: [
                              IconButton(
                                icon: Icon(state.isPlaying
                                    ? Icons.stop
                                    : Icons.play_arrow),
                                onPressed: () => bloc.add(PlayAudioEvent()),
                              ),
                              Expanded(
                                child: Text(
                                  state.isPlaying
                                      ? "Playing..."
                                      : "Play recording",
                                  style: GoogleFonts.urbanist(),
                                ),
                              ),
                              IconButton(
                                icon: const Icon(Icons.close, color: Colors.red),
                                onPressed: () => bloc.add(DeleteAudioEvent()),
                                tooltip: 'Delete recording',
                              ),
                            ],
                          ),
                        ),
                      InkWell(
                        borderRadius: BorderRadius.circular(8.r),
                        onTap: () async {
                          if (!state.isRecording) {
                            bloc.add(StartRecordingEvent());
                          } else {
                            bloc.add(StopRecordingEvent());
                          }
                        },
                        child: Container(
                          padding: const EdgeInsetsDirectional.symmetric(
                              horizontal: 20, vertical: 16),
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
                                color: state.isRecording
                                    ? context.colors.error
                                    : context.colors.primary,
                              ),
                              Text(
                                state.isRecording
                                    ? "Recording..."
                                    : "Tap to Record",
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

                  // picked_images:
                  if (state.selectedImages.isNotEmpty)
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 4,
                        crossAxisSpacing: 8,
                        mainAxisSpacing: 8,
                      ),
                      itemCount: state.selectedImages.length,
                      itemBuilder: (context, index) {
                        return Stack(
                          clipBehavior: Clip.none,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: Image.file(
                                state.selectedImages[index],
                                height: 70,
                                width: 70,
                                fit: BoxFit.cover,
                              ),
                            ),
                            Positioned(
                              right: -6,
                              top: -6,
                              child: GestureDetector(
                                onTap: () => bloc.add(RemoveImageEvent(index)),
                                child: Container(
                                  padding: const EdgeInsets.all(2),
                                  decoration: BoxDecoration(
                                    color: Theme.of(context).colorScheme.error,
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(
                                    Icons.close,
                                    size: 16,
                                    color:
                                        Theme.of(context).colorScheme.onPrimary,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                    ),

                  // photo:
                  Column(
                    spacing: 10,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Photo",
                        style: GoogleFonts.urbanist(
                          color: context.colors.scrim,
                          fontWeight: FontWeight.w600,
                          fontSize: 18.sp,
                        ),
                      ),
                      Row(
                        spacing: 10,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // camera_part:
                          Flexible(
                            flex: 1,
                            child: InkWell(
                              borderRadius: BorderRadius.circular(8.r),
                              onTap: () {
                                bloc.add(PickImageEvent(ImageSource.camera));
                              },
                              child: Container(
                                padding: const EdgeInsetsDirectional.symmetric(
                                    horizontal: 20, vertical: 16),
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
                                    Text(
                                      "Camera",
                                      style: GoogleFonts.urbanist(
                                          fontWeight: FontWeight.w600,
                                          fontSize: 16.sp,
                                          color: context.colors.scrim),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),

                          // gallery_part:
                          Flexible(
                            flex: 1,
                            child: InkWell(
                              borderRadius: BorderRadius.circular(8.r),
                              onTap: () {
                                bloc.add(PickImageEvent(ImageSource.gallery));
                              },
                              child: Container(
                                padding: const EdgeInsetsDirectional.symmetric(
                                    horizontal: 20, vertical: 16),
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
                                    Text(
                                      "Gallery",
                                      style: GoogleFonts.urbanist(
                                          fontWeight: FontWeight.w600,
                                          fontSize: 16.sp,
                                          color: context.colors.scrim),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        ),
        bottomNavigationBar: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: 24),
              color: context.colors.onPrimary,
              child: BlocBuilder<AddMoreDetailsBloc, AddMoreDetailsState>(
                builder: (context, state) {
                  return GestureDetector(
                    onTap: isSaving
                        ? null
                        : () {
                      setState(() => isSaving = true);

                      Future.delayed(const Duration(seconds: 2), () {
                        context.go("/");
                      });
                    },

                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          vertical: 15, horizontal: 30),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(1000),
                        color: isSaving
                            ? context.colors.primary.withOpacity(0.5)
                            : context.colors.primary,
                      ),
                      child: isSaving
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

            SizedBox(height: 20,),
          ],
        ),
      ),
    );
  }
}
// onTap: state.isSaving
//     ? null
//     : () {
//   print("Saving...");
//   context.read<AddMoreDetailsBloc>().add(SaveDetailsToFirestoreEvent());
// },