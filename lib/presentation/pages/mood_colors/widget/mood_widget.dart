import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';

import 'change_emoji.dart';

class Moods extends StatefulWidget {
  final List<Color>? selectedColors;
  final List<String> initialEmojis;

  const Moods({
    super.key,
    this.selectedColors,
    required this.initialEmojis,
  });

  @override
  State<Moods> createState() => _MoodsState();
}

class _MoodsState extends State<Moods> {
  late List<String> currentEmojis;

  @override
  void initState() {
    super.initState();
    currentEmojis = widget.initialEmojis;
  }

  @override
  Widget build(BuildContext context) {
    final colors = widget.selectedColors ?? [
      Colors.red, Colors.orange, Colors.yellow, Colors.green, Colors.greenAccent
    ];

    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8.r),
            border: Border.all(width: 1, color: context.colors.dividerLight),
            color: context.colors.onPrimary,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(5, (index) {
              return ColorFiltered(
                colorFilter: ColorFilter.mode(colors[index], BlendMode.srcATop),
                child: SvgPicture.asset(currentEmojis[index]),
              );
            }),
          ),
        ),
        Positioned(
          top: -5,
          right: -5,
          child: InkWell(
            onTap: () async {
              final newEmojis = await Navigator.push<List<String>>(
                context,
                MaterialPageRoute(
                  builder: (context) => ChangeEmoji(
                    currentEmojis: currentEmojis,
                    onEmojisChanged: (newEmojis) {
                      setState(() {
                        currentEmojis = newEmojis;
                      });
                    },
                  ),
                ),
              );

              if (newEmojis != null) {
                setState(() {
                  currentEmojis = newEmojis;
                });
              }
            },
            child: SvgPicture.asset("assets/icons/pencil_rounded.svg"),
          ),
        ),
      ],
    );
  }
}


