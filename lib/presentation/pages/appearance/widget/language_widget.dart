import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';

class LanguageWidget extends StatefulWidget {
  const LanguageWidget({super.key});

  @override
  State<LanguageWidget> createState() => _LanguageWidgetState();
}

class _LanguageWidgetState extends State<LanguageWidget> {
  int? selectedIndex = 0;

  List<String> listOfLanguages = [
    'English',
    'Spanish',
    'Mandarin Chinese',
    'Hindi',
    'Arabic',
    'Bengali',
    'Portuguese',
    'Russian',
    'Japanese',
    'German',
    'French',
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding:
          const EdgeInsetsDirectional.symmetric(horizontal: 20, vertical: 16),
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: context.colors.onPrimary,
      ),
      child: ListView.separated(
          shrinkWrap: true,
          itemCount: listOfLanguages.length,
          separatorBuilder: (context, index) {
            return index > -1
                ? Divider(
                    thickness: 1,
                    color: context.colors.dividerLight,
                  )
                : const SizedBox.shrink();
          },
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: () {
                setState(() {
                  selectedIndex = index;
                });
              },
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        listOfLanguages[index],
                        style: GoogleFonts.urbanist(
                          fontWeight: FontWeight.w600,
                          color: context.colors.scrim,
                          fontSize: 20.sp,
                        ),
                      ),
                      if (selectedIndex == index)
                        SvgPicture.asset(
                          "assets/icons/confirm.svg",
                          color: context.colors.primary,
                        ),
                    ],
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                ],
              ),
            );
          }),
    );
  }
}
