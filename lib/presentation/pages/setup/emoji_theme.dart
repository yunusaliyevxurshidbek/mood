import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';
import 'package:mood_tracker/presentation/pages/setup/components/shimmer_loading.dart';
import '../../blocs/setup/setup_bloc.dart';
import '../../blocs/setup/setup_event.dart';
import '../../blocs/setup/setup_state.dart';

class EmojiTheme extends StatefulWidget {
  const EmojiTheme({super.key});

  @override
  State<EmojiTheme> createState() => _EmojiThemeState();
}

class _EmojiThemeState extends State<EmojiTheme> {
  List<List<String>> allEmojiPacks = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadEmojisFromFirestore();
  }

  Future<void> _loadEmojisFromFirestore() async {
    try {
      final packs = await _fetchEmojiPacks();
      setState(() {
        allEmojiPacks = packs;
        isLoading = false;
      });
    } catch (e) {
      print("Error loading emoji packs: $e");
      setState(() => isLoading = false);
    }
  }

  Future<List<List<String>>> _fetchEmojiPacks() async {
    List<List<String>> packs = [];
    final documentId = 'K1xUW6PZxumvcMY6HExF';

    for (int i = 1; i <= 6; i++) {
      final collectionName = "emoji_$i";
      try {
        final querySnapshot = await FirebaseFirestore.instance
            .collection('emojis')
            .doc(documentId)
            .collection(collectionName)
            .orderBy('position')
            .get();

        final pack =
            querySnapshot.docs.map((doc) => doc['svg'] as String).toList();

        if (pack.isNotEmpty) {
          packs.add(pack);
        }
      } catch (e) {
        print("Error fetching $collectionName: $e");
      }
    }

    return packs;
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SetupBloc, SetupState>(
      builder: (context, state) {
        return isLoading
            ? Center(
                child: Column(
                children: [
                  Text(
                    "Choose your emoji theme",
                    textAlign: TextAlign.center,
                    style: GoogleFonts.urbanist(
                      fontSize: 24.sp,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 5, bottom: 30),
                    child: Text(
                      "Make mood tracking fun. Pick the emoji theme you prefer.",
                      textAlign: TextAlign.center,
                      style: GoogleFonts.urbanist(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  shimmerLoading(),
                ],
              ))
            : Container(
                alignment: Alignment.topCenter,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: <Widget>[
                    Text(
                      "Choose your emoji theme",
                      textAlign: TextAlign.center,
                      style: GoogleFonts.urbanist(
                        fontSize: 24.sp,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 5, bottom: 30),
                      child: Text(
                        "Make mood tracking fun. Pick the emoji theme you prefer.",
                        textAlign: TextAlign.center,
                        style: GoogleFonts.urbanist(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    ...List.generate(allEmojiPacks.length, (index) {
                      final emojis = allEmojiPacks[index];
                      final emojiId = "emoji_$index";
                      final isSelected = emojiId == state.emojiThemeId;
                      final isPremium = index >= 4;

                      return GestureDetector(
                        onTap: () {
                          context
                              .read<SetupBloc>()
                              .add(UpdateEmojiTheme(emojiId));
                        },
                        child: Container(
                          width: 1.sw - 48,
                          height: 0.12.sw + 47,
                          margin: const EdgeInsets.only(bottom: 15),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              width: 2,
                              color: isSelected
                                  ? context.colors.primary
                                  : const Color(0xffeeeeee),
                            ),
                          ),
                          child: Stack(
                            clipBehavior: Clip.none,
                            children: <Widget>[
                              Positioned(
                                left: 0,
                                right: 0,
                                top: 5,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 20,
                                    horizontal: 24,
                                  ),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: emojis
                                        .map((svg) => SvgPicture.string(
                                              svg,
                                              width: 0.12.sw,
                                              height: 0.12.sw,
                                            ))
                                        .toList(),
                                  ),
                                ),
                              ),
                              if (isPremium)
                                Positioned(
                                  top: -5,
                                  right: -5,
                                  child: Container(
                                    width: 28,
                                    height: 28,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(28),
                                      color: const Color(0xffFF981F),
                                    ),
                                    padding: const EdgeInsets.all(4),
                                    child: SvgPicture.asset(
                                      "assets/icons/premium.svg",
                                      height: 15,
                                    ),
                                  ),
                                )
                            ],
                          ),
                        ),
                      );
                    }),
                  ],
                ),
              );
      },
    );
  }
}
