import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';
import 'package:mood_tracker/presentation/pages/account_security/widget/delete_account_sheet.dart';

import '../../../blocs/account_security/deactivate_bloc.dart';
import '../../../blocs/account_security/deactivate_state.dart';
import 'deactivate_account_sheet.dart';
import 'device_management.dart';

class AccountSecurityWidget extends StatefulWidget {
  const AccountSecurityWidget({super.key});

  @override
  State<AccountSecurityWidget> createState() => _AccountSecurityWidgetState();
}

class _AccountSecurityWidgetState extends State<AccountSecurityWidget> {
  bool biometric = false;
  bool face = false;
  bool sms = false;
  bool google = false;

  @override
  Widget build(BuildContext context) {
    return BlocListener<AccountBloc, AccountState>(
      listener: (context, state) {
        if (state is AccountSuccess) {
          context.go('/auth');
        } else if (state is AccountFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message)),
          );
        }
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: context.colors.onPrimary,
        ),
        child: Column(
          spacing: 15,
          children: [
            // 1:
            Row(
              children: [
                Text(
                  "Biometric ID",
                  style: GoogleFonts.urbanist(
                    fontWeight: FontWeight.w600,
                    fontSize: 20.sp,
                    color: context.colors.scrim,
                  ),
                ),
                const Spacer(),
                Transform.scale(
                  scale: 0.7,
                  child: Switch(
                    value: biometric,
                    onChanged: (value) {
                      setState(() {
                        biometric = value;
                      });
                    },
                    activeColor: context.colors.onPrimary,
                    activeTrackColor: context.colors.primary,
                  ),
                ),
              ],
            ),

            // 2:
            Row(
              children: [
                Text(
                  "Face ID",
                  style: GoogleFonts.urbanist(
                    fontWeight: FontWeight.w600,
                    fontSize: 20.sp,
                    color: context.colors.scrim,
                  ),
                ),
                const Spacer(),
                Transform.scale(
                  scale: 0.7,
                  child: Switch(
                    value: face,
                    onChanged: (value) {
                      setState(() {
                        face = value;
                      });
                    },
                    activeColor: context.colors.onPrimary,
                    activeTrackColor: context.colors.primary,
                  ),
                ),
              ],
            ),

            // 3:
            Row(
              children: [
                Text(
                  "SMS Authenticator",
                  style: GoogleFonts.urbanist(
                    fontWeight: FontWeight.w600,
                    fontSize: 20.sp,
                    color: context.colors.scrim,
                  ),
                ),
                const Spacer(),
                Transform.scale(
                  scale: 0.7,
                  child: Switch(
                    value: sms,
                    onChanged: (value) {
                      setState(() {
                        sms = value;
                      });
                    },
                    activeColor: context.colors.onPrimary,
                    activeTrackColor: context.colors.primary,
                  ),
                ),
              ],
            ),

            // 4:
            Row(
              children: [
                Text(
                  "Google Authenticator",
                  style: GoogleFonts.urbanist(
                    fontWeight: FontWeight.w600,
                    fontSize: 20.sp,
                    color: context.colors.scrim,
                  ),
                ),
                const Spacer(),
                Transform.scale(
                  scale: 0.7,
                  child: Switch(
                    value: google,
                    onChanged: (value) {
                      setState(() {
                        google = value;
                      });
                    },
                    activeColor: context.colors.onPrimary,
                    activeTrackColor: context.colors.primary,
                  ),
                ),
              ],
            ),

            // 5:
            GestureDetector(
              onTap: () {
                context.push("/forgot");
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Change Password",
                    style: GoogleFonts.urbanist(
                      fontWeight: FontWeight.w600,
                      fontSize: 20.sp,
                      color: context.colors.scrim,
                    ),
                  ),
                  SvgPicture.asset(
                    "assets/icons/arrow_right.svg",
                    height: 20,
                    width: 20,
                    color: context.colors.scrim,
                  )
                ],
              ),
            ),

            // 6:
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const DeviceManagementPage()),
                    );
                  },
                  child: Row(
                    children: [
                      Text(
                        "Device Management",
                        style: GoogleFonts.urbanist(
                          fontWeight: FontWeight.w600,
                          fontSize: 20.sp,
                          color: context.colors.scrim,
                        ),
                      ),
                      const Spacer(),
                      SvgPicture.asset(
                        "assets/icons/arrow_right.svg",
                        height: 20,
                        width: 20,
                        color: context.colors.scrim,
                      )
                    ],
                  ),
                ),
                Text(
                  "Manage your account on the various \n "
                  "devices you own.",
                  style: GoogleFonts.urbanist(
                    fontWeight: FontWeight.w400,
                    color: context.colors.greyScale700,
                    fontSize: 15.sp,
                  ),
                )
              ],
            ),

            // 7:
            GestureDetector(
              onTap: () {
                confirmDeactivation(context);
              },
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        "Deactivate Account",
                        style: GoogleFonts.urbanist(
                          fontWeight: FontWeight.w600,
                          fontSize: 20.sp,
                          color: context.colors.scrim,
                        ),
                      ),
                      const Spacer(),
                      SvgPicture.asset(
                        "assets/icons/arrow_right.svg",
                        height: 20,
                        width: 20,
                        color: context.colors.scrim,
                      )
                    ],
                  ),
                  Text(
                    "Temporarily deactivate your account.\n Easily reactivate when you're ready.",
                    style: GoogleFonts.urbanist(
                      fontWeight: FontWeight.w400,
                      color: context.colors.greyScale700,
                      fontSize: 15.sp,
                    ),
                  )
                ],
              ),
            ),

            // 8:
            GestureDetector(
              onTap: () {
                confirmDelete(context);
              },
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        "Delete Account",
                        style: GoogleFonts.urbanist(
                          fontWeight: FontWeight.w600,
                          fontSize: 20.sp,
                          color: context.colors.alert,
                        ),
                      ),
                      const Spacer(),
                      SvgPicture.asset(
                        "assets/icons/arrow_right.svg",
                        height: 20,
                        width: 20,
                        color: context.colors.scrim,
                      )
                    ],
                  ),
                  Text(
                    "Permanently remove your account and \n data. Proceed with caution.",
                    style: GoogleFonts.urbanist(
                      fontWeight: FontWeight.w400,
                      color: context.colors.greyScale700,
                      fontSize: 15.sp,
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
