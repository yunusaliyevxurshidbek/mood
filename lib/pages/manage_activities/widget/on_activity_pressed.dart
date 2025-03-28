import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/constants/app_colors.dart';
import 'package:mood_tracker/pages/manage_activities/widget/add_new_activity.dart';
import 'package:mood_tracker/pages/manage_activities/widget/bottom_sheet.dart';
import 'package:mood_tracker/pages/manage_activities/widget/edit_menu.dart';

import '../../../data/datasources/local/activity_pressed_list.dart';
import 'activity_pressed_edit_menu.dart';

class OnActivityPressed extends StatelessWidget {
  OnActivityPressed({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F5F5),
      appBar: AppBar(
        surfaceTintColor:const Color(0xffF5F5F5) ,
        backgroundColor: const Color(0xffF5F5F5),
        leading: Padding(
          padding: const EdgeInsets.only(left: 24, top: 15, bottom: 15),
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
          "Work(8)",
          style: GoogleFonts.urbanist(
              fontSize: 24.sp,
              color: const Color(0xff212121),
              height: 1.4,
              fontWeight: FontWeight.bold),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 24),
            child: InkWell(
              onTap: () {
                showModalBottomSheet(
                  context: context,
                  backgroundColor: Colors.transparent,
                  builder: (BuildContext context) {
                    return const AddNewActivity();
                  },
                );
              },
              child: SvgPicture.asset("assets/icons/plus.svg"),
            ),
          )
        ],
      ),
      body: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24,vertical: 8),
        decoration: BoxDecoration(
          color: context.colors.onSecondary,
        ),
        child: ListView.builder(
          itemCount: activity_pressed.length,
          itemBuilder: (context,index) {
            var activity = activity_pressed[index];
            return Container(
              padding: const EdgeInsets.only(left: 16,top: 8,bottom: 8),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8.r),
                color: context.colors.onPrimary,
              ),
              child:  Row(
                spacing: 15,
                children: [
                  InkWell(
                    onLongPress: () {
                      // TODO:
                    },
                    child: SvgPicture.asset(
                        "assets/icons/drag.svg"
                    ),
                  ),

                  Image.asset(
                    activity['icon'],
                  ),


                  Text("${activity['title']}",style: GoogleFonts.urbanist(
                      fontWeight: FontWeight.w600,
                      color: context.colors.scrim,
                      fontSize: 20.sp
                  ),),

                  const Spacer(),
                  ActivityPressedEditMenu(context),

                ],
              ),

            );
          },
        ),
      ),
    );
  }
}
