import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';

import 'delete_activity_sheet.dart';
import 'edit_activity_sheet.dart';

Widget ActivityPressedEditMenu(context) {
  return PopupMenuButton<String>(
    borderRadius: BorderRadius.circular(10.r),
    color: const Color(0xFFFFFFFF),
    icon: SvgPicture.asset("assets/icons/dots.svg"),
    onSelected: (value) => _handleMenuSelection(value, context),
    itemBuilder: (context) => [
      PopupMenuItem(
          value: 'edit',
          child: Column(
            spacing: 15,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                spacing: 10,
                children: [
                  SvgPicture.asset(
                    "assets/icons/pencil_colorless.svg",
                  ),
                  Text(
                    'Edit',
                    style: GoogleFonts.urbanist(
                      fontWeight: FontWeight.w600,
                      fontSize: 18.sp,
                      color: context.colors.scrim,
                    ),
                  ),
                ],
              ),
              Divider(
                height: 1,
                color: context.colors.dividerLight,
              ),
            ],
          )),
      PopupMenuItem(
          value: 'delete',
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            spacing: 10,
            children: [
              SvgPicture.asset(
                "assets/icons/bin.svg",
                color: context.colors.alert,
              ),
              Text(
                'Delete',
                style: GoogleFonts.urbanist(
                  fontWeight: FontWeight.w600,
                  fontSize: 18.sp,
                  color: context.colors.alert,
                ),
              ),
            ],
          )),
    ],
  );
}

void _handleMenuSelection(String value, BuildContext context) {
  switch (value) {
    case 'edit':
      showModalBottomSheet(
        context: context,
        backgroundColor: Colors.transparent,
        builder: (BuildContext context) {
          return EditActivitySheet();
        },
      );
      break;
    case 'delete':
      showModalBottomSheet(
        context: context,
        backgroundColor: Colors.transparent,
        builder: (BuildContext context) {
          return const DeleteActivitySheet();
        },
      );
      break;
  }
}
