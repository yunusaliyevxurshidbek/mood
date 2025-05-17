import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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

  String colorToHex(Color color, {bool leadingHashSign = true}) {
    return '${leadingHashSign ? '#' : ''}'
        '${color.red.toRadixString(16).padLeft(2, '0')}'
        '${color.green.toRadixString(16).padLeft(2, '0')}'
        '${color.blue.toRadixString(16).padLeft(2, '0')}';
  }

  Future<Widget> loadSvgWithCustomBackground(String svg, Color bgColor) async {
    print("bgColor: $bgColor");
    String rawSvg = await rootBundle.loadString(svg);
    rawSvg = rawSvg.replaceFirst(
      RegExp(r'fill="#[0-9A-Fa-f]{6}"'), // replace specific background fill
      'fill="${colorToHex(bgColor)}"',
    );
    return SvgPicture.string(rawSvg);
  }

  @override
  Widget build(BuildContext context) {
    final colors = widget.selectedColors ??
        [
          Colors.red,
          Colors.orange,
          Colors.yellow,
          Colors.green,
          Colors.greenAccent
        ];

    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          padding: const EdgeInsetsDirectional.symmetric(
              horizontal: 16, vertical: 20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8.r),
            border: Border.all(width: 1, color: context.colors.dividerLight),
            color: context.colors.onPrimary,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(5, (index) {
              return FutureBuilder(
                  future: loadSvgWithCustomBackground(
                      currentEmojis[index], colors[index]),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const SizedBox();
                    } else if (snapshot.hasError) {
                      return const Icon(Icons.error, color: Colors.red);
                    } else {
                      return snapshot.data!;
                    }
                  });
              // return  SvgPicture.asset(
              //   currentEmojis[index],
              //   color: colors[index],
              // );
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
