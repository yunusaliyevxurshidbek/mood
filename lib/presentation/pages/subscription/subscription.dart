import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';

import '../account/widgets/upgrade_plan/widgets/upgrade_text.dart';

class Subscription extends StatefulWidget {
  const Subscription({super.key});

  @override
  State<Subscription> createState() => _SubscriptionState();
}

class _SubscriptionState extends State<Subscription> {
  callAccountPage() {
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.onSecondary,
      appBar: AppBar(
        backgroundColor: context.colors.onSecondary,
        title: Text(
          "Billing & Subscriptions",
          style: GoogleFonts.urbanist(
              fontSize: 24.sp,
              color: const Color(0xff212121),
              height: 1.4,
              fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        leading: Padding(
          padding:
              const EdgeInsetsDirectional.only(start: 24, top: 15, bottom: 15),
          child: GestureDetector(
            onTap: () {
              callAccountPage();
            },
            child: SvgPicture.asset(
              "assets/icons/arrow_left_long.svg",
              height: 28,
              width: 28,
            ),
          ),
        ),
      ),
      body: Padding(
        padding:
            const EdgeInsetsDirectional.symmetric(horizontal: 24, vertical: 8),
        child: Column(
          spacing: 15,
          children: [
            Stack(
              children: [
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: context.colors.onPrimary,
                    borderRadius: BorderRadius.circular(12),
                    border:
                        Border.all(width: 1, color: context.colors.onPrimary),
                  ),
                  child: Column(
                    spacing: 15,
                    children: [
                      Column(
                        spacing: 10,
                        children: [
                          Text(
                            "Lumio Premium",
                            style: GoogleFonts.urbanist(
                              fontWeight: FontWeight.w700,
                              fontSize: 18.sp,
                              color: context.colors.scrim,
                            ),
                          ),
                          SizedBox(
                            height: 30,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  r"$49.99",
                                  style: GoogleFonts.urbanist(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 30.sp,
                                    color: context.colors.scrim,
                                  ),
                                ),
                                Text(
                                  " / year",
                                  style: GoogleFonts.urbanist(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 15.sp,
                                    color: context.colors.scrim,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          Divider(
                            thickness: 1,
                            color: context.colors.dividerLight,
                          ),
                          const UpgradeText(),
                        ],
                      ),
                      Divider(
                        thickness: 1,
                        color: context.colors.dividerLight,
                      ),
                      Text(
                        "Your current plan",
                        style: GoogleFonts.urbanist(
                          fontWeight: FontWeight.w600,
                          color: context.colors.greyScale700,
                          fontSize: 16.sp,
                        ),
                      )
                    ],
                  ),
                ),
                Positioned(
                  top: 0,
                  right: 0,
                  child: Container(
                    width: 65,
                    height: 25,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: context.colors.primary,
                      borderRadius: const BorderRadius.only(
                        topRight: Radius.circular(12),
                        bottomLeft: Radius.circular(10),
                      ),
                    ),
                    child: Text(
                      "Save 17%",
                      style: GoogleFonts.urbanist(
                        fontWeight: FontWeight.w500,
                        fontSize: 12.sp,
                        color: context.colors.onPrimary,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: "Your subscription will expire on Dec 22, 2025.\n",
                    style: GoogleFonts.urbanist(
                      fontWeight: FontWeight.w400,
                      color: context.colors.greyScale700,
                      fontSize: 15.sp,
                    ),
                  ),
                  TextSpan(
                    text: "Renew or cancel your subscription ",
                    style: GoogleFonts.urbanist(
                      fontWeight: FontWeight.w400,
                      color: context.colors.greyScale700,
                      fontSize: 15.sp,
                    ),
                  ),
                  TextSpan(
                    text: "here",
                    style: GoogleFonts.urbanist(
                      fontWeight: FontWeight.w400,
                      color: context.colors.primary,
                      fontSize: 15.sp,
                    ),
                  ),
                ],
              ),
              textAlign: TextAlign.center,
            )
          ],
        ),
      ),
    );
  }
}
