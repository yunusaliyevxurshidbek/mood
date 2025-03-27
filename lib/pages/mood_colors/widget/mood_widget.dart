import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mood_tracker/constants/app_colors.dart';
import 'package:mood_tracker/pages/mood_colors/widget/change_emoji.dart';

class Moods extends StatelessWidget {
  const Moods({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 16,vertical: 20),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8.r),
            border: Border.all(width: 1,color: context.colors.dividerLight
            ),
            color: context.colors.onPrimary,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            SvgPicture.asset("assets/pack/1_1.svg"),
            SvgPicture.asset("assets/pack/1_2.svg"),
            SvgPicture.asset("assets/pack/1_3.svg"),
            SvgPicture.asset("assets/pack/1_4.svg"),
            SvgPicture.asset("assets/pack/1_5.svg")
          ],
        ),
      ),
        Positioned(
          top: -5,
          right: -5,
          child: InkWell(
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => ChangeEmoji()));
            },
            child: SvgPicture.asset(
                "assets/icons/pencil_rounded.svg"
            ),
          ),
        ),
    ],
    );
  }
}
