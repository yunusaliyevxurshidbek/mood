import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';

Widget buildEmojiSection(
  List<String> emojis,
  BuildContext context, {
  required bool isSelected,
  required VoidCallback onTap,
}) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 10),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: onTap,
          child: Container(
            padding: const EdgeInsetsDirectional.symmetric(
                horizontal: 10, vertical: 20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8.r),
              color: context.colors.onPrimary,
              border: isSelected
                  ? Border.all(
                      color: context.colors.primary,
                      width: 1,
                    )
                  : null,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: emojis
                  .map((svgString) => Container(
                        width: 40,
                        height: 40,
                        child: SvgPicture.string(
                          svgString,
                          fit: BoxFit.contain,
                        ),
                      ))
                  .toList(),
            ),
          ),
        ),
      ],
    ),
  );
}
