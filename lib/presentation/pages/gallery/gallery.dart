import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';

import '../../../data/models/photo_gallery_model.dart';
import '../../blocs/photo_gallery/gallery_cubit.dart';

class Gallery extends StatelessWidget {
  const Gallery({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => PhotoGalleryCubit()..loadFakeGallery(),
      child: Scaffold(
        backgroundColor: context.colors.onSecondary,
        appBar: AppBar(
          surfaceTintColor: context.colors.onSecondary,
          backgroundColor: context.colors.onSecondary,
          title: Text(
            "Photo Gallery",
            style: GoogleFonts.urbanist(
              fontSize: 25.sp,
              color: context.colors.onPrimaryContainer,
              fontWeight: FontWeight.w600,
            ),
          ),
          centerTitle: true,
          leading: Padding(
            padding: const EdgeInsetsDirectional.only(start: 15),
            child: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () {
                context.pop();
              },
            ),
          ),
          actions: [
            Padding(
              padding: const EdgeInsetsDirectional.only(end: 24),
              child: InkWell(
                child: SvgPicture.asset("assets/icons/search.svg"),
              ),
            )
          ],
        ),
        body: BlocBuilder<PhotoGalleryCubit, List<PhotoGallery>>(
          builder: (context, posts) {
            if (posts.isEmpty) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }
            return Container(
              padding: const EdgeInsetsDirectional.symmetric(
                  horizontal: 24, vertical: 8),
              child: ListView.builder(
                itemCount: posts.length,
                itemBuilder: (context, index) {
                  final post = posts[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 20),
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8.r),
                        color: context.colors.onPrimary,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            post.date,
                            style: GoogleFonts.urbanist(
                              fontWeight: FontWeight.w600,
                              color: context.colors.component,
                              fontSize: 15.sp,
                            ),
                          ),
                          const SizedBox(height: 10),
                          GridView.builder(
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 4,
                              crossAxisSpacing: 5,
                              mainAxisSpacing: 5,
                            ),
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: post.images.length,
                            itemBuilder: (context, imageIndex) {
                              return Image.network(
                                post.images[imageIndex],
                                fit: BoxFit.cover,
                                loadingBuilder:
                                    (context, child, loadingProgress) {
                                  if (loadingProgress == null) return child;
                                  return Center(
                                    child: CircularProgressIndicator(
                                      value:
                                          loadingProgress.expectedTotalBytes !=
                                                  null
                                              ? loadingProgress
                                                      .cumulativeBytesLoaded /
                                                  loadingProgress
                                                      .expectedTotalBytes!
                                              : null,
                                    ),
                                  );
                                },
                                errorBuilder: (context, error, stackTrace) =>
                                    Container(color: context.colors.grey300),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
