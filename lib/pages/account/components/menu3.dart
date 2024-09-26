import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/constants/menu_constants.dart';
import 'package:mood_tracker/pages/account/components/logout_dialog.dart';

class Menu3 extends StatelessWidget {
  const Menu3({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1.sw,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
          color: const Color(0xffffffff),
          borderRadius: BorderRadius.circular(8)),
      child: Column(
        children: MENU3.map((e) {
          return ListTile(
            dense: true,
            onTap: () {
              if (e["url"] == "/logout") {
                showModalBottomSheet(
                    context: context,
                    builder: (context) {
                      return const LogoutDialog();
                    });
              } else {
                context.push("${e["url"]}");
              }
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
                  color: e["title"] == "Logout"
                      ? const Color(0xffF75555)
                      : const Color(0xff212121)),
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
