import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';
import 'package:mood_tracker/presentation/pages/mood_colors/widget/custom_mood.dart';
import 'package:mood_tracker/presentation/pages/mood_colors/widget/mood_widget.dart';
import '../../../data/models/edit_moods_model.dart';

class MoodColors extends StatefulWidget {
  const MoodColors({super.key});

  @override
  State<MoodColors> createState() => _MoodColorsState();
}

class _MoodColorsState extends State<MoodColors> {
  List<EditMoodsModel> palettes = [
    EditMoodsModel(colors: [
      Colors.red,
      Colors.orange,
      Colors.yellow,
      Colors.green,
      Colors.greenAccent
    ], isSelected: false),
    EditMoodsModel(colors: [
      Colors.purple,
      Colors.blue,
      Colors.lightGreen,
      Colors.yellowAccent,
      Colors.pink
    ], isSelected: false),
    EditMoodsModel(colors: [
      Colors.blue,
      Colors.yellow,
      Colors.green,
      Colors.redAccent,
      Colors.orange
    ], isSelected: false),
    EditMoodsModel(colors: [
      Colors.pink,
      Colors.orange,
      Colors.yellow,
      Colors.green,
      Colors.blue
    ], isPremium: true, isSelected: false),
    EditMoodsModel(colors: [
      Colors.brown,
      Colors.blueAccent,
      Colors.greenAccent,
      Colors.teal,
      Colors.blue
    ], isPremium: true, isSelected: false),
  ];

  List<Color>? selectedPalette;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F5F5),
      appBar: AppBar(
        backgroundColor: const Color(0xffF5F5F5),
        surfaceTintColor: const Color(0xffF5F5F5),
        title: Text(
          "Edit Moods & Colors",
          style: GoogleFonts.urbanist(
              fontSize: 25.sp,
              color: context.colors.onPrimaryContainer,
              fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        leading: Padding(
          padding: const EdgeInsets.only(left: 15),
          child: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () {
              context.pop();
            },
          ),
        ),
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
              child: Column(
                spacing: 10,
                children: [
                  Moods(
                    selectedColors: selectedPalette,
                    initialEmojis: const [
                      "assets/pack/1_1.svg",
                      "assets/pack/1_2.svg",
                      "assets/pack/1_3.svg",
                      "assets/pack/1_4.svg",
                      "assets/pack/1_5.svg",
                    ],
                  ),
                  Divider(
                    thickness: 1,
                    color: context.colors.dividerLight,
                  ),
                  InkWell(
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const CustomMood()));
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 24, vertical: 20),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8.r),
                        border: Border.all(
                            width: 1, color: context.colors.dividerLight),
                        color: context.colors.onPrimary,
                      ),
                      child: Text(
                        "Custom Mood Colors",
                        style: GoogleFonts.urbanist(
                          fontSize: 20.sp,
                          fontWeight: FontWeight.w600,
                          color: context.colors.scrim,
                        ),
                      ),
                    ),
                  ),
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: palettes.length,
                    itemBuilder: (context, index) {
                      final palette = palettes[index];

                      return GestureDetector(
                        key: ValueKey(index),
                        onTap: () {
                          setState(() {
                            for (var p in palettes) {
                              p.isSelected = false;
                            }
                            palette.isSelected = true;
                            selectedPalette = palette.colors;
                          });
                        },
                        child: Stack(
                          clipBehavior: Clip.none,
                          children: [
                            Container(
                              margin: const EdgeInsets.only(bottom: 10),
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 20),
                              decoration: BoxDecoration(
                                color: context.colors.onPrimary,
                                borderRadius: BorderRadius.circular(8.r),
                                border: palette.isSelected
                                    ? Border.all(
                                        color: context.colors.primary, width: 1)
                                    : Border.all(
                                        color: context.colors.dividerLight,
                                        width: 1),
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                children: palette.colors.map((color) {
                                  return Container(
                                    width: 40,
                                    height: 40,
                                    decoration: BoxDecoration(
                                      color: color,
                                      shape: BoxShape.circle,
                                    ),
                                  );
                                }).toList(),
                              ),
                            ),
                            if (palette.isPremium)
                              Positioned(
                                right: -8,
                                top: -8,
                                child: SvgPicture.asset(
                                  "assets/icons/crown_rounded.svg",
                                ),
                              ),
                          ],
                        ),
                      );
                    },
                  ),
                  const SizedBox(
                    height: 70,
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              color: const Color(0xFFFFFFFF),
              child: GestureDetector(
                onTap: () {
                  Navigator.pop(context, selectedPalette);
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
