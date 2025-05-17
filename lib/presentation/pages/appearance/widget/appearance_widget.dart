import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';
import 'package:provider/provider.dart';
import '../../../../core/services/theme_mode_type.dart';
import '../language.dart';
import 'theme_bottom_sheet.dart';

class AppearanceWidget extends StatefulWidget {
  const AppearanceWidget({super.key});

  @override
  State<AppearanceWidget> createState() => _AppearanceWidgetState();
}

class _AppearanceWidgetState extends State<AppearanceWidget> {
  callLanguageList() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => Language()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        spacing: 20,
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: context.colors.onPrimary,
            ),
            child: Column(
              spacing: 15,
              children: [
                // 1:
                InkWell(
                  onTap: () {
                    // Biron bir widget ichida
                    AppearanceThemeBottomSheet.show(context,
                        Provider.of<ThemeManager>(context, listen: false));
                  },
                  child: Container(
                    child: Row(
                      spacing: 10,
                      children: [
                        Text(
                          "Theme",
                          style: GoogleFonts.urbanist(
                            fontWeight: FontWeight.w600,
                            fontSize: 20.sp,
                            color: context.colors.scrim,
                          ),
                        ),
                        const Spacer(),
                        Text(
                          "Light",
                          style: GoogleFonts.urbanist(
                            fontWeight: FontWeight.w600,
                            fontSize: 18.sp,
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
                ),

                // 2:
                InkWell(
                  onTap: () {
                    callLanguageList();
                  },
                  child: Container(
                    child: Row(
                      spacing: 10,
                      children: [
                        Text(
                          "App Language",
                          style: GoogleFonts.urbanist(
                            fontWeight: FontWeight.w600,
                            fontSize: 20.sp,
                            color: context.colors.scrim,
                          ),
                        ),
                        const Spacer(),
                        Text(
                          "English",
                          style: GoogleFonts.urbanist(
                            // tr() no need:
                            fontWeight: FontWeight.w600,
                            fontSize: 18.sp,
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
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
