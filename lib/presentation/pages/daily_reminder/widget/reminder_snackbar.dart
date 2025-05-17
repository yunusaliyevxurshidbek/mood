import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';

void showCustomSnackBar(BuildContext context, DateTime scheduledDateTime) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      backgroundColor: context.colors.primary,
      elevation: 6,
      content: Row(
        spacing: 12,
        children: [
          Icon(
            Icons.notifications_active,
            color: context.colors.onPrimary,
          ),
          Expanded(
            child: Column(
              spacing: 5,
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Reminder Scheduled!",
                  style: GoogleFonts.urbanist(
                    fontWeight: FontWeight.bold,
                    fontSize: 18.sp,
                    color: context.colors.onPrimary,
                  ),
                ),
                Text(
                  DateFormat('MMMM d, yyyy - hh:mm a')
                      .format(scheduledDateTime),
                  style: GoogleFonts.urbanist(
                    fontWeight: FontWeight.w500,
                    fontSize: 14,
                    color: context.colors.onPrimary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      duration: const Duration(seconds: 3),
    ),
  );
}
