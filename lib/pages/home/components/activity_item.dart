import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class ActivityItem extends StatelessWidget {
  const ActivityItem({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 16),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(100),
          border: Border.all(width: 1, color: Colors.black.withOpacity(0.1))),
      child: Text(
        text,
        style: GoogleFonts.urbanist(
            fontSize: 10.sp, color: Colors.black, fontWeight: FontWeight.w500),
      ),
    );
  }
}
