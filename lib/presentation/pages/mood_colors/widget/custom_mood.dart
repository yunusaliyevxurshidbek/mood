import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';
import '../../../../data/datasources/local/custom_mood_colors.dart';

class CustomMood extends StatefulWidget {
  const CustomMood({super.key});

  @override
  State<CustomMood> createState() => _CustomMoodState();
}

class _CustomMoodState extends State<CustomMood> {
  List<Color?> selectedColors = List.filled(5, null);
  int? selectedEmojiIndex;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.onSecondary,
      appBar: AppBar(
        backgroundColor: context.colors.onSecondary,
        surfaceTintColor: context.colors.onSecondary,
        title: Text(
          "Custom Mood Colors",
          style: GoogleFonts.urbanist(
            fontWeight: FontWeight.w700,
            fontSize: 25.sp,
            color: context.colors.scrim,
          ),
        ),
        centerTitle: true,
        leading: Container(
          height: 50,
          width: 50,
          padding: const EdgeInsets.all(20),
          child: InkWell(
            onTap: () {
              Navigator.pop(context);
            },
            child: SvgPicture.asset(
              "assets/icons/remove.svg",
              fit: BoxFit.cover,
            ),
          ),
        ),
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsetsDirectional.symmetric(
                horizontal: 24, vertical: 8),
            child: Container(
              padding: const EdgeInsetsDirectional.symmetric(
                  horizontal: 16, vertical: 20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8.r),
                color: context.colors.onPrimary,
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: List.generate(5, (index) {
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedEmojiIndex = index;
                          });
                        },
                        child: Container(
                          padding: const EdgeInsets.all(3),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(100),
                            color: selectedEmojiIndex == index
                                ? Colors.blue.withOpacity(0.4)
                                : Colors.transparent,
                          ),
                          child: ColorFiltered(
                            colorFilter: ColorFilter.mode(
                              selectedColors[index] ?? Colors.transparent,
                              selectedColors[index] != null
                                  ? BlendMode.srcATop
                                  : BlendMode.dst,
                            ),
                            child: SvgPicture.asset(
                                "assets/pack/1_${index + 1}.svg"),
                          ),
                        ),
                      );
                    }),
                  ),
                  const SizedBox(height: 20),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 5,
                      childAspectRatio: 1,
                      crossAxisSpacing: 8,
                      mainAxisSpacing: 8,
                    ),
                    itemCount: colorRows.length * colorRows[0].length,
                    itemBuilder: (context, index) {
                      int row = index ~/ 5;
                      int col = index % 5;
                      Color currentColor = colorRows[row][col];

                      return InkWell(
                        onTap: () {
                          if (selectedEmojiIndex != null) {
                            setState(() {
                              selectedColors[selectedEmojiIndex!] =
                                  currentColor;
                            });
                          }
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            color: currentColor,
                            borderRadius: BorderRadius.circular(100),
                            border: selectedEmojiIndex != null &&
                                    selectedColors[selectedEmojiIndex!] ==
                                        currentColor
                                ? Border.all(
                                    color: context.colors.primary,
                                    width: 2,
                                  )
                                : null,
                          ),
                          child: selectedEmojiIndex != null &&
                                  selectedColors[selectedEmojiIndex!] ==
                                      currentColor
                              ? Icon(
                                  Icons.check,
                                  color: context.colors.onPrimary,
                                )
                              : null,
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 80),
                ],
              ),
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              padding: const EdgeInsetsDirectional.symmetric(
                  horizontal: 24, vertical: 16),
              color: const Color(0xFFFFFFFF),
              child: GestureDetector(
                onTap: () {
                  Navigator.pop(context, selectedColors);
                },
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(vertical: 15, horizontal: 30),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(1000),
                    color: const Color(0xFF81B44F),
                  ),
                  child: Text(
                    "OK",
                    style: GoogleFonts.urbanist(
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFFFFFFFF),
                      fontSize: 14.sp,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
