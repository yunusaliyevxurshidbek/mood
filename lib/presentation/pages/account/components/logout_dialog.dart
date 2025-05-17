import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/light_mode.dart';
import '../../../../core/services/logout.dart';
import '../../../widgets/custom_button.dart';

class LogoutDialog extends StatelessWidget {
  const LogoutDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 290,
      width: 1.sw,
      padding:
          const EdgeInsetsDirectional.only(start: 24, end: 24, bottom: 24),
      decoration: const BoxDecoration(
          borderRadius: BorderRadius.only(
              topLeft: Radius.circular(8), topRight: Radius.circular(8)),
          color: Colors.white),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.only(top: 10, bottom: 10),
            child: Container(
              width: 40,
              height: 3,
              decoration: BoxDecoration(
                  color: const Color(0xffEEEEEE),
                  borderRadius: BorderRadius.circular(8)),
            ),
          ),
          Text(
            "Logout",
            style: GoogleFonts.urbanist(
                fontSize: 18.sp,
                color: const Color(0xffF75555),
                fontWeight: FontWeight.bold),
          ),
          const Divider(
            color: Color(0xffEEEEEE),
          ),
          Text(
            "Sure you want to log out?",
            style: GoogleFonts.urbanist(
                fontSize: 14.sp,
                color: const Color(0xff212121),
                fontWeight: FontWeight.bold),
          ),
          const Divider(
            color: Color(0xffEEEEEE),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              CustomButton(
                text: "Cancel",
                onClick: () {
                  context.pop(true);
                },
                width: 0.5.sw - 30,
                bgColor: LightMode.main.withOpacity(0.1),
                color: LightMode.main,
              ),
              CustomButton(
                text: "Yes, Logout",
                onClick: () {
                  logoutOnStartup();
                  context.go("/auth");
                },
                width: 0.5.sw - 30,
                bgColor: LightMode.main,
                color: Colors.white,
              )
            ],
          )
        ],
      ),
    );
  }
}
