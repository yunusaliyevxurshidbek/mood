import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';

class DeleteActivitySheet extends StatelessWidget {
  const DeleteActivitySheet({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding:
          const EdgeInsetsDirectional.symmetric(horizontal: 24, vertical: 16),
      decoration: BoxDecoration(
        color: context.colors.onPrimary,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(8.r),
          topRight: Radius.circular(8.r),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        spacing: 10,
        children: [
          Text(
            'Delete Group "Overtime"',
            style: GoogleFonts.urbanist(
              fontWeight: FontWeight.w700,
              color: context.colors.alert,
              fontSize: 20.sp,
            ),
          ),
          Divider(
            thickness: 1,
            color: context.colors.dividerLight,
          ),
          Container(
            padding: EdgeInsetsDirectional.symmetric(horizontal: 24),
            child: Column(
              spacing: 8,
              children: [
                Text(
                  "Sure you want to delete this activity?",
                  style: GoogleFonts.urbanist(
                    fontWeight: FontWeight.w600,
                    fontSize: 18.sp,
                    color: context.colors.scrim,
                  ),
                ),
                Text(
                  "Deleting activity will "
                  "remove it from all associated logs. This action cannot be undone.",
                  style: GoogleFonts.urbanist(
                    fontWeight: FontWeight.w400,
                    fontSize: 16.sp,
                    color: context.colors.greyScale,
                  ),
                ),
              ],
            ),
          ),
          Divider(
            thickness: 1,
            color: context.colors.dividerLight,
          ),
          Row(
            spacing: 15,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Expanded(
                child: InkWell(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: 12),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(100),
                      color: context.colors.onSecondary,
                    ),
                    child: Text(
                      "Cancel",
                      style: GoogleFonts.urbanist(
                        fontWeight: FontWeight.w700,
                        color: context.colors.primary,
                        fontSize: 18.sp,
                      ),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: InkWell(
                  onTap: () {},
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(100),
                      color: context.colors.primary,
                    ),
                    child: Text(
                      "Yes, Delete",
                      style: GoogleFonts.urbanist(
                        fontWeight: FontWeight.w700,
                        color: context.colors.onPrimary,
                        fontSize: 18.sp,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
