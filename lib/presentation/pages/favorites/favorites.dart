import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';
import 'package:mood_tracker/presentation/pages/favorites/widget/edit_menu.dart';

import '../../../data/models/fav_post_model.dart';
import '../../blocs/favorites/favorites_cubit.dart';

class Favorites extends StatelessWidget {
  Favorites({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => PostCubit()..loadFakeData(),
      child: Scaffold(
        backgroundColor: context.colors.onSecondary,
        appBar: AppBar(
          backgroundColor: context.colors.onSecondary,
          surfaceTintColor: context.colors.onSecondary,
          title: Text(
            "Favorites",
            style: GoogleFonts.urbanist(
                fontSize: 25.sp,
                color: context.colors.scrim,
                fontWeight: FontWeight.w600),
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
        body: BlocBuilder<PostCubit, List<Post>>(
          builder: (context, posts) {
            if (posts.isEmpty) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }
            return Container(
              padding:
                  EdgeInsetsDirectional.symmetric(horizontal: 24, vertical: 8),
              child: ListView.builder(
                itemCount: posts.length,
                itemBuilder: (context, index) {
                  final post = posts[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 20),
                    child: Container(
                      padding: EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8.r),
                        color: context.colors.onPrimary,
                      ),
                      child: Column(
                        spacing: 10,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // top_part:
                          Row(
                            spacing: 10,
                            children: [
                              // main_icon:
                              SvgPicture.asset(
                                post.icon,
                              ),

                              // title/time:
                              Column(
                                spacing: 5,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // title:
                                  Text(
                                    post.title,
                                    style: GoogleFonts.urbanist(
                                      fontWeight: FontWeight.w700,
                                      color: context.colors.scrim,
                                      fontSize: 20.sp,
                                    ),
                                  ),

                                  // time:
                                  Text(
                                    post.formattedDateTime,
                                    style: GoogleFonts.urbanist(
                                      fontWeight: FontWeight.w400,
                                      fontSize: 14.sp,
                                      color: context.colors.greyScale700,
                                    ),
                                  ),
                                ],
                              ),

                              // share/edit icons:
                              Spacer(),
                              InkWell(
                                borderRadius: BorderRadius.circular(100),
                                onTap: () {},
                                child:
                                    SvgPicture.asset("assets/icons/share.svg"),
                              ),
                              buildPopupMenu(context),
                            ],
                          ),

                          // elements:
                          Wrap(
                            spacing: 8,
                            children: post.tags
                                .map((tag) => Chip(
                                      label: Text(
                                        tag,
                                        style: GoogleFonts.urbanist(
                                          fontWeight: FontWeight.w600,
                                          color: context.colors.scrim,
                                          fontSize: 15.sp,
                                        ),
                                      ),
                                      backgroundColor: context.colors.onPrimary,
                                      shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(100),
                                        side: BorderSide(
                                            width: 1,
                                            color: context.colors.border),
                                      ),
                                    ))
                                .toList(),
                          ),

                          // note:
                          Text(
                            post.note,
                            style: GoogleFonts.urbanist(
                              fontWeight: FontWeight.w500,
                              fontSize: 18.sp,
                              color: context.colors.greyScale,
                            ),
                          ),

                          // audio:
                          if (post.audio != null)
                            Container(
                              padding: EdgeInsetsDirectional.symmetric(
                                  horizontal: 10, vertical: 5),
                              width: MediaQuery.of(context).size.width,
                              alignment: AlignmentDirectional.centerStart,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(6.r),
                                  border: Border.all(
                                      color: context.colors.dividerLight)),
                              child: Icon(Icons.play_circle,
                                  size: 35,
                                  color: Theme.of(context).primaryColor),
                            ),

                          // images:
                          Wrap(
                            spacing: 8,
                            children: post.images
                                .map((img) => Container(
                                      decoration: BoxDecoration(
                                        borderRadius:
                                            BorderRadius.circular(8.r),
                                      ),
                                      child: ClipRRect(
                                        borderRadius:
                                            BorderRadius.circular(8.r),
                                        child: Image.asset(
                                          img,
                                          width: 70,
                                          height: 70,
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    ))
                                .toList(),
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
