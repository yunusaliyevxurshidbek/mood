import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';
import 'package:mood_tracker/data/models/daily_activity_category_model.dart';
import 'package:shimmer/shimmer.dart';
import '../../../data/repositories/daily_activity_emojis.dart';

class DailyActivity extends StatefulWidget {
  const DailyActivity({super.key});

  @override
  State<DailyActivity> createState() => _DailyActivityState();
}

class _DailyActivityState extends State<DailyActivity> {
  Map<String, bool> expandedStates = {};
  Set<String> selectedEmojis = {};


  late Future<List<EmojiCategoryModel>> categoriesFuture;


  @override
  void initState() {
    super.initState();
    categoriesFuture = getAllEmojis();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.onSecondary,
      appBar: AppBar(
        backgroundColor: context.colors.onSecondary,
        surfaceTintColor: context.colors.onSecondary,
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: SvgPicture.asset(
              "assets/icons/remove.svg",
            ),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              "What have you done?",
              style: GoogleFonts.urbanist(
                fontWeight: FontWeight.w700,
                fontSize: 25.sp,
                color: context.colors.scrim,
              ),
            ),
            SizedBox(height: 20.h),
            Expanded(
              child: FutureBuilder<List<EmojiCategoryModel>>(
                future: categoriesFuture,
                builder: (context, snapshot) {
                  final List<String> defaultCategory = ["Emotions", "Work"];
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return ListView.builder(
                      itemCount: defaultCategory.length,
                      itemBuilder: (context, index) {
                        final categoryName = defaultCategory[index];

                        return Container(
                          margin: const EdgeInsets.only(bottom: 15),
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: context.colors.onPrimary,
                            borderRadius: BorderRadius.circular(8.r),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                categoryName,
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 20.sp,
                                  color: context.colors.scrim,
                                ),
                              ),
                              const SizedBox(height: 16),
                              Divider(thickness: 1,color: context.colors.dividerLight,),
                              const SizedBox(height: 8),

                              Shimmer.fromColors(
                                baseColor: context.colors.grey300!,
                                highlightColor: context.colors.grey100!,
                                child: GridView.builder(
                                  shrinkWrap: true,
                                  physics: const NeverScrollableScrollPhysics(),
                                  itemCount: 8,
                                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 4,
                                    crossAxisSpacing: 8,
                                    mainAxisSpacing: 8,
                                  ),
                                  itemBuilder: (context, index) {
                                    return Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Container(
                                          width: 48,
                                          height: 48,
                                          decoration: BoxDecoration(
                                            color: context.colors.onPrimary,
                                            shape: BoxShape.circle,
                                          ),
                                        ),
                                        const SizedBox(height: 6),
                                        Container(
                                          width: 30,
                                          height: 10,
                                          color: context.colors.onPrimary,
                                        ),
                                      ],
                                    );
                                  },
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    );
                  }
                  else if (snapshot.hasError) {
                    return Center(child: Text("Error: ${snapshot.error}"));
                  } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                    return const Center(child: Text("No Data"));
                  }

                  final categories = snapshot.data!;

                  return ListView.builder(
                    itemCount: categories.length,
                    itemBuilder: (context, index) {
                      final category = categories[index];
                      String capitalize(String s) => s[0].toUpperCase() + s.substring(1);
                      final isExpanded = expandedStates[category.categoryName] ?? true;

                      return Container(
                        padding: const EdgeInsets.all(16),
                        margin: const EdgeInsets.only(bottom: 15),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8.r),
                          color: context.colors.onPrimary,
                        ),
                        child: Column(
                          spacing: 8,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(
                                  capitalize(category.categoryName),
                                  style: TextStyle(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 20.sp,
                                    color: context.colors.scrim,
                                  ),
                                ),

                                const Spacer(),
                                SvgPicture.asset(
                                  "assets/icons/plus.svg",
                                  color: context.colors.primary,
                                ),
                                const SizedBox(width: 10,),
                                GestureDetector(
                                  onTap:() {
                                    setState(() {
                                      expandedStates[category.categoryName] = !isExpanded;
                                    });
                                  },
                                  child: SvgPicture.asset(
                                    isExpanded
                                       ? "assets/icons/arrow_up.svg"
                                       : "assets/icons/arrow_down2.svg",height: 24,width: 24,
                                    color: context.colors.scrim,
                                  ),
                                ),
                              ],
                            ),

                            if(isExpanded)
                            Divider(
                              thickness: 1,
                              color: context.colors.dividerLight,
                            ),

                            if(isExpanded)
                              GridView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 4,
                                crossAxisSpacing: 8,
                                mainAxisSpacing: 8,
                              ),
                              itemCount: category.emojis.length,
                              itemBuilder: (context, index) {
                                final emoji = category.emojis[index];
                                final isSelected = selectedEmojis.contains('${category.categoryName}-${emoji.text}');

                                return InkWell(
                                  borderRadius: BorderRadius.circular(100),
                                  onTap: () {
                                    setState(() {
                                      final key = "${category.categoryName}-${emoji.text}";
                                      if(selectedEmojis.contains(key)) {
                                        selectedEmojis.remove(key);
                                      } else{
                                        selectedEmojis.add(key);
                                      }
                                    });
                                  },
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.all(8),
                                        decoration: BoxDecoration(
                                          color: isSelected
                                              ? context.colors.primary
                                              : Colors.transparent,
                                          shape: BoxShape.circle,
                                          border: Border.all(
                                              width: 1,
                                              color: isSelected
                                                  ? Colors.transparent
                                                  : context.colors.dividerLight
                                          )
                                        ),
                                        child: Text(
                                            emoji.icon,
                                            style: TextStyle(
                                                fontSize: 24.sp
                                            )
                                        ),
                                      ),

                                      Text(
                                        emoji.text,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(fontSize: 12.sp, color: context.colors.scrim),
                                        textAlign: TextAlign.center,
                                      ),

                                    ],
                                  ),
                                );
                              },
                            ),
                              const SizedBox(height: 10,),

                          ],
                        ),
                      );
                    },
                  );

                },
              ),
            )
          ],
        ),
      ),
    );
  }
}
