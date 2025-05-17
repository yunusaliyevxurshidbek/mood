import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';
import 'package:mood_tracker/presentation/pages/manage_activities/widget/select_activity_emoji.dart';

class EditActivitySheet extends StatefulWidget {
  EditActivitySheet({Key? key}) : super(key: key);

  @override
  State<EditActivitySheet> createState() => _EditActivitySheetState();
}

class _EditActivitySheetState extends State<EditActivitySheet> {
  TextEditingController _fieldController =
      TextEditingController(text: "Overtime");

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
            "Edit Activity",
            style: GoogleFonts.urbanist(
              fontWeight: FontWeight.w700,
              color: context.colors.scrim,
              fontSize: 20.sp,
            ),
          ),
          Divider(
            thickness: 1,
            color: context.colors.dividerLight,
          ),
          InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => EmojiSelectionScreen()),
              );
            },
            child: Container(
              padding: EdgeInsets.all(15),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(100),
                border:
                    Border.all(width: 1, color: context.colors.dividerLight),
              ),
              child: Image.asset("assets/images/clock_colored.png"),
            ),
          ),
          Text(
            "Activity Emoji",
            style: GoogleFonts.urbanist(
              fontSize: 15.sp,
              fontWeight: FontWeight.w400,
              color: context.colors.greyScale600,
            ),
          ),
          Column(
            spacing: 8,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Activity Name",
                style: GoogleFonts.urbanist(
                  fontWeight: FontWeight.w600,
                  fontSize: 18.sp,
                  color: context.colors.scrim,
                ),
              ),
              Container(
                padding: EdgeInsetsDirectional.symmetric(
                  horizontal: 20,
                ),
                width: double.infinity,
                decoration: BoxDecoration(
                  color: context.colors.onSecondary,
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: TextField(
                  controller: _fieldController,
                  decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: "Enter Name...",
                      hintStyle: GoogleFonts.urbanist(
                        fontWeight: FontWeight.w400,
                        fontSize: 15.sp,
                        color: context.colors.component,
                      )),
                ),
              ),
            ],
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
                    padding: EdgeInsets.symmetric(vertical: 12),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(100),
                      color: context.colors.primary,
                    ),
                    child: Text(
                      "Save",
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
