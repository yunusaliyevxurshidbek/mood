import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';
import 'build_emoji_section.dart';

class ChangeEmoji extends StatefulWidget {
  final List<String> currentEmojis;
  final ValueChanged<List<String>> onEmojisChanged;

  const ChangeEmoji({
    super.key,
    required this.currentEmojis,
    required this.onEmojisChanged,
  });

  @override
  State<ChangeEmoji> createState() => _ChangeEmojiState();
}

class _ChangeEmojiState extends State<ChangeEmoji> {
  int? selectedPackIndex;
  late List<List<String>> allEmojiPacks = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadEmojisFromFirestore();
  }

  Future<void> _loadEmojisFromFirestore() async {
    try {
      final emojiPacks = await _fetchEmojiPacks();

      setState(() {
        allEmojiPacks = emojiPacks;

        for (int i = 0; i < allEmojiPacks.length; i++) {
          if (listEquals(widget.currentEmojis, allEmojiPacks[i])) {
            selectedPackIndex = i;
            break;
          }
        }

        isLoading = false;
      });
    } catch (e) {
      print("Error loading emojis: $e");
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
    return Scaffold(
      backgroundColor: context.colors.onSecondary,
      appBar: AppBar(
        backgroundColor: const Color(0xffF5F5F5),
        surfaceTintColor: const Color(0xffF5F5F5),
        title: Text(
          "Change Emoji Theme",
          style: GoogleFonts.urbanist(
            fontSize: 25.sp,
            color: context.colors.onPrimaryContainer,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
        leading: Padding(
          padding: const EdgeInsetsDirectional.only(start: 0),
          child: InkWell(
            onTap: () => Navigator.pop(context),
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
        children: [
          if (isLoading)
            const Center(child: CircularProgressIndicator())
          else
            SingleChildScrollView(
              padding: const EdgeInsetsDirectional.symmetric(
                  horizontal: 24, vertical: 8),
              child: Column(
                children: [
                  for (int i = 0; i < allEmojiPacks.length; i++)
                    _buildEmojiPack(i, allEmojiPacks[i], context),
                  const SizedBox(height: 80),
                ],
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
                  if (selectedPackIndex != null) {
                    widget.onEmojisChanged(allEmojiPacks[selectedPackIndex!]);
                  }
                  Navigator.pop(context);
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

  Widget _buildEmojiPack(int index, List<String> emojis, BuildContext context) {
    final isPremium = index >= 4;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        buildEmojiSection(
          emojis,
          context,
          isSelected: selectedPackIndex == index,
          onTap: () => setState(() => selectedPackIndex = index),
        ),
        if (isPremium)
          Positioned(
            top: -5,
            right: -5,
            child: SvgPicture.asset("assets/icons/crown_rounded.svg"),
          ),
      ],
    );
  }
}
