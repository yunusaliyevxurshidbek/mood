import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/constants/app_colors.dart';
import 'package:mood_tracker/pages/mood_colors/widget/build_emoji_section.dart';

class ChangeEmoji extends StatefulWidget {
  const ChangeEmoji({super.key});

  @override
  State<ChangeEmoji> createState() => _ChangeEmojiState();
}

class _ChangeEmojiState extends State<ChangeEmoji> {
  int? selectedPackIndex;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F5F5),
      appBar: AppBar(
        backgroundColor: const Color(0xffF5F5F5),
        surfaceTintColor: const Color(0xffF5F5F5),
        title: Text(
          "Change Emoji Theme",
          style: GoogleFonts.urbanist(
              fontSize: 25.sp,
              color: context.colors.onPrimaryContainer,
              fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        leading: Padding(
          padding: const EdgeInsets.only(left: 0),
          child: InkWell(
            onTap: () {
              Navigator.pop(context);
            },
            child: Container(
              padding: EdgeInsets.all(20),
              height: 50,
              width: 50,
              child: SvgPicture.asset(
                "assets/icons/remove.svg",
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
      ),
      body: Stack(
        children:[
        SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
          child: Column(
            children: [
              buildEmojiSection(
                [
                  "assets/pack/1_1.svg",
                  "assets/pack/2.svg",
                  "assets/pack/3.svg",
                  "assets/pack/4.svg",
                  "assets/pack/5.svg",
                ],
                context,
                isSelected: selectedPackIndex == 0,
                onTap: () => setState(() => selectedPackIndex = 0),
              ),

              buildEmojiSection(
                [
                  "assets/pack/w_1.svg",
                  "assets/pack/w_2.svg",
                  "assets/pack/w_3.svg",
                  "assets/pack/w_4.svg",
                  "assets/pack/w_5.svg",
                ],
                context,
                isSelected: selectedPackIndex == 1,
                onTap: () => setState(() => selectedPackIndex = 1),
              ),

              buildEmojiSection(
                [
                  "assets/pack/p_1.svg",
                  "assets/pack/p_2.svg",
                  "assets/pack/p_3.svg",
                  "assets/pack/p_4.svg",
                  "assets/pack/p_5.svg",
                ],
                context,
                isSelected: selectedPackIndex == 2,
                onTap: () => setState(() => selectedPackIndex = 2),
              ),

              buildEmojiSection(
                [
                  "assets/pack/4.1.svg",
                  "assets/pack/4.2.svg",
                  "assets/pack/4.3.svg",
                  "assets/pack/4.4.svg",
                  "assets/pack/4.5.svg",
                ],
                context,
                isSelected: selectedPackIndex == 3,
                onTap: () => setState(() => selectedPackIndex = 3),
              ),

              Stack(
                clipBehavior: Clip.none,
                children: [
                  buildEmojiSection(
                    [
                      "assets/pack/b_1.svg",
                      "assets/pack/b_2.svg",
                      "assets/pack/b_3.svg",
                      "assets/pack/b_4.svg",
                      "assets/pack/b_5.svg",
                    ],
                    context,
                    isSelected: selectedPackIndex == 4,
                    onTap: () => setState(() => selectedPackIndex = 4),
                  ),
                  Positioned(
                    top: -5,
                    right: -5,
                    child: SvgPicture.asset("assets/icons/crown_rounded.svg"),
                  )
                ],
              ),

              Stack(
                clipBehavior: Clip.none,
                children: [
                  buildEmojiSection(
                    [
                      "assets/pack/r_1.svg",
                      "assets/pack/r_2.svg",
                      "assets/pack/r_3.svg",
                      "assets/pack/r_4.svg",
                      "assets/pack/r_5.svg",
                    ],
                    context,
                    isSelected: selectedPackIndex == 5,
                    onTap: () => setState(() => selectedPackIndex = 5),
                  ),
                  Positioned(
                    top: -5,
                    right: -5,
                    child: SvgPicture.asset("assets/icons/crown_rounded.svg"),
                  )
                ],
              ),

              SizedBox(height: 80,),
            ],
          ),
        ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              color: Color(0xFFFFFFFF),
              child: GestureDetector(
                onTap: () {
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 30),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(1000),
                    color:Color(0xFF81B44F),
                  ),
                  child: Text(
                    "OK",
                    style: GoogleFonts.urbanist(
                      fontWeight: FontWeight.w700,
                      color: Color(0xFFFFFFFF),
                      fontSize: 14.sp,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ]
      ),
    );
  }
}