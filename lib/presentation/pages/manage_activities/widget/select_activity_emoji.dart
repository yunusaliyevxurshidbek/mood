import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';

import '../../../../core/services/log_service.dart';
import '../../../../data/datasources/local/select_activity_emoji_list.dart';

class EmojiSelectionScreen extends StatefulWidget {
  const EmojiSelectionScreen({super.key});

  @override
  State<EmojiSelectionScreen> createState() => _EmojiSelectionScreenState();
}

class _EmojiSelectionScreenState extends State<EmojiSelectionScreen> {
  int? selectedEmojiIndex;
  int selectedCategoryIndex = 0;
  String searchQuery = '';
  final TextEditingController _searchController = TextEditingController();

  List<String> get filteredEmojis {
    final category = emojiCategories[selectedCategoryIndex];
    if (searchQuery.isEmpty) {
      return category.emojis;
    }
    return category.emojis.where((emoji) {
      return emoji.contains(searchQuery);
    }).toList();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.onPrimary,
      appBar: AppBar(
        backgroundColor: context.colors.onPrimary,
        surfaceTintColor: context.colors.onPrimary,
        title: Text(
          'Select Activity Emoji',
          style: GoogleFonts.urbanist(
              fontWeight: FontWeight.w700,
              fontSize: 24.sp,
              color: context.colors.scrim),
        ),
        centerTitle: true,
        leading: Padding(
          padding: const EdgeInsetsDirectional.only(start: 16),
          child: InkWell(
            onTap: () {
              Navigator.pop(context);
            },
            child: Container(
                padding: EdgeInsets.all(10),
                child: SvgPicture.asset("assets/icons/remove.svg")),
          ),
        ),
      ),
      body: Padding(
        padding:
            const EdgeInsetsDirectional.symmetric(horizontal: 16, vertical: 16),
        child: Column(
          spacing: 15,
          children: [
            // search_field:
            Container(
              alignment: AlignmentDirectional.centerStart,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10.r),
                color: context.colors.onSecondary,
              ),
              child: TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: 'Search emojis...',
                  hintStyle: GoogleFonts.urbanist(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w400,
                    color: context.colors.textLight,
                  ),
                  prefixIcon: Padding(
                    padding:
                        const EdgeInsetsDirectional.symmetric(horizontal: 12),
                    child: SvgPicture.asset(
                      "assets/icons/search.svg",
                      color: context.colors.textLight,
                    ),
                  ),
                  prefixIconConstraints: BoxConstraints(
                    minWidth: 40,
                    minHeight: 40,
                  ),
                  contentPadding: EdgeInsets.symmetric(vertical: 12),
                  border: InputBorder.none,
                ),
                onChanged: (value) {
                  setState(() {
                    searchQuery = value;
                  });
                },
              ),
            ),

            // filter_buttons:
            Container(
              height: 50,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: emojiCategories.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsetsDirectional.only(end: 8.0),
                    child: ChoiceChip(
                      label: Text(
                        emojiCategories[index].name,
                        style: GoogleFonts.urbanist(
                          color: selectedCategoryIndex == index
                              ? context.colors.onPrimary
                              : context.colors.scrim,
                          fontWeight: FontWeight.w600,
                          fontSize: 18.sp,
                        ),
                      ),
                      selected: selectedCategoryIndex == index,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(100),
                        side:
                            BorderSide(color: context.colors.border, width: 1),
                      ),
                      backgroundColor: context.colors.onPrimary,
                      selectedColor: context.colors.primary,
                      showCheckmark: false,
                      onSelected: (selected) {
                        setState(() {
                          selectedCategoryIndex = index;
                          _searchController.clear();
                          searchQuery = '';
                        });
                      },
                    ),
                  );
                },
              ),
            ),

            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.all(8),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 6,
                  mainAxisSpacing: 8,
                  crossAxisSpacing: 8,
                ),
                itemCount: filteredEmojis.length,
                itemBuilder: (context, index) {
                  bool isSelected = selectedEmojiIndex == index;

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedEmojiIndex = index;
                      });
                      LogService.i('Selected emoji: ${filteredEmojis[index]}');
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8.r),
                        color: isSelected
                            ? context.colors.grey200
                            : Colors.transparent,
                      ),
                      child: Center(
                        child: Text(
                          filteredEmojis[index],
                          style: const TextStyle(fontSize: 24),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class EmojiCategory {
  final String name;
  final List<String> emojis;

  EmojiCategory({required this.name, required this.emojis});
}
