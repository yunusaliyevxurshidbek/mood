import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';
import 'package:mood_tracker/presentation/pages/manage_activities/widget/bottom_sheet.dart';
import 'package:mood_tracker/presentation/pages/manage_activities/widget/edit_menu.dart';
import 'package:mood_tracker/presentation/pages/manage_activities/widget/on_activity_pressed.dart';

import '../../../data/datasources/local/manage_activities_list.dart';

class ManageActivities extends StatelessWidget {
  ManageActivities({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F5F5),
      appBar: AppBar(
        surfaceTintColor: const Color(0xffF5F5F5),
        backgroundColor: const Color(0xffF5F5F5),
        leading: Padding(
          padding:
              const EdgeInsetsDirectional.only(start: 24, top: 15, bottom: 15),
          child: GestureDetector(
            onTap: () {
              Navigator.pop(context);
            },
            child: SvgPicture.asset(
              "assets/icons/arrow_left_long.svg",
              fit: BoxFit.contain,
              width: 22,
            ),
          ),
        ),
        centerTitle: true,
        title: Text(
          "Manage Activities",
          style: GoogleFonts.urbanist(
              fontSize: 24.sp,
              color: const Color(0xff212121),
              height: 1.4,
              fontWeight: FontWeight.bold),
        ),
        actions: [
          Padding(
            padding: const EdgeInsetsDirectional.only(end: 24),
            child: InkWell(
              onTap: () {
                showModalBottomSheet(
                  context: context,
                  backgroundColor: Colors.transparent,
                  builder: (BuildContext context) {
                    return const AddGroupBottomSheet();
                  },
                );
              },
              child: SvgPicture.asset("assets/icons/plus.svg"),
            ),
          )
        ],
      ),
      body: Container(
        padding:
            const EdgeInsetsDirectional.symmetric(horizontal: 24, vertical: 8),
        decoration: BoxDecoration(
          color: context.colors.onSecondary,
        ),
        child: ListView.builder(
          itemCount: activities.length,
          itemBuilder: (context, index) {
            var activity = activities[index];
            return InkWell(
              onTap: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => OnActivityPressed()));
              },
              child: Container(
                padding: const EdgeInsetsDirectional.only(
                    start: 16, top: 8, bottom: 8),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8.r),
                  color: context.colors.onPrimary,
                ),
                child: Row(
                  children: [
                    InkWell(
                      onLongPress: () {
                        // TODO:
                      },
                      child: SvgPicture.asset("assets/icons/drag.svg"),
                    ),
                    Checkbox(
                      value: activity["selected"],
                      onChanged: (bool? value) {},
                    ),
                    Text(
                      "${activity['title']} (${activity['count']})",
                      style: GoogleFonts.urbanist(
                          fontWeight: FontWeight.w600,
                          color: context.colors.scrim,
                          fontSize: 20.sp),
                    ),
                    const Spacer(),
                    ActivitiesEditMenu(context),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
