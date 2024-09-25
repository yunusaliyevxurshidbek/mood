import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/constants/menu_constants.dart';

class Menu2 extends StatelessWidget {
  const Menu2({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1.sw,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
          color: const Color(0xffffffff),
          borderRadius: BorderRadius.circular(8)),
      child: Column(
        children: MENU2.map((e) {
          return ListTile(
            dense: true,
            onTap: () {
              context.push("${e["url"]}");
            },
            leading: SvgPicture.asset(
              "${e["icon"]}",
              width: 24,
            ),
            contentPadding: EdgeInsets.zero,
            title: Text(
              "${e["title"]}",
              style: GoogleFonts.urbanist(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xff212121)),
            ),
            trailing: Icon(
              Icons.keyboard_arrow_right,
              size: 24.sp,
            ),
          );
        }).toList(),
      ),
    );
  }
}
