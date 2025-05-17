import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';

Future<String?> showBirthDatePicker(BuildContext context) {
  DateTime selectedDate = DateTime(2000, 1, 1);

  return showModalBottomSheet<String>(
    context: context,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
    ),
    builder: (context) {
      return StatefulBuilder(
        builder: (context, setState) {
          return Container(
            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
            height: 300,
            child: Column(
              children: [
                Text(
                  "Select your birth date",
                  style: GoogleFonts.urbanist(
                    fontSize: 24.sp,
                    fontWeight: FontWeight.w700,
                    color: context.colors.scrim,
                  ),
                ),
                Expanded(
                  child: CupertinoDatePicker(
                    mode: CupertinoDatePickerMode.date,
                    initialDateTime: selectedDate,
                    maximumDate: DateTime.now(),
                    minimumYear: 1950,
                    maximumYear: DateTime.now().year,
                    onDateTimeChanged: (DateTime date) {
                      setState(() => selectedDate = date);
                    },
                  ),
                ),
                InkWell(
                  borderRadius: BorderRadius.circular(100),
                  onTap: () {
                    final formatted =
                        DateFormat('MM-dd-yyyy').format(selectedDate);
                    Navigator.pop(context, formatted);
                  },
                  child: Container(
                    padding: const EdgeInsetsDirectional.symmetric(
                        horizontal: 30, vertical: 10),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(100),
                      color: context.colors.primary,
                    ),
                    child: Text(
                      "Save",
                      style: GoogleFonts.urbanist(
                        fontWeight: FontWeight.w600,
                        color: context.colors.onPrimary,
                        fontSize: 16.sp,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      );
    },
  );
}
