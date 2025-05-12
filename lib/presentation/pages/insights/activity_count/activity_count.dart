import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';
import 'package:mood_tracker/core/services/log_service.dart';
import 'package:mood_tracker/presentation/blocs/activity_count/activity_count_bloc.dart';
import 'package:mood_tracker/presentation/blocs/activity_count/activity_count_event.dart';
import '../../../../data/models/insight_models/activity_count_model.dart';
import '../../../blocs/activity_count/activity_count_state.dart';

class ActivityCount extends StatefulWidget {
   ActivityCount({super.key});

  @override
  State<ActivityCount> createState() => _ActivityCountState();
}

class _ActivityCountState extends State<ActivityCount> {
  static const int rowsToShow = 3;
  bool showAll = false;
  @override
  Widget build(BuildContext context) {
     return BlocProvider(
       create: (context) => ActivityCountBloc()..add(LoadActivities()),
       child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        decoration: BoxDecoration(
            color: context.colors.onPrimary,
            borderRadius: BorderRadius.circular(8.r)
        ),
         child: Column(
           spacing: 10,
           children: [
             //! top_part:
             Row(
               mainAxisAlignment: MainAxisAlignment.spaceBetween,
               children: [
                 Text(
                   "Activity Count",
                   style: GoogleFonts.urbanist(
                     color: context.colors.scrim,
                     fontSize: 16.sp,
                     fontWeight: FontWeight.bold,
                   ),
                 ),

                 //! filter_activities:
                 // Container(
                 //   decoration: BoxDecoration(
                 //     borderRadius: BorderRadius.circular(100),
                 //     color: context.colors.onPrimary,
                 //     border: Border.all(width: 1,color: context.colors.border),
                 //   ),
                 //   child: Padding(
                 //     padding: const EdgeInsets.all(10),
                 //     child: Row(
                 //       spacing: 10,
                 //       children: [
                 //         Text("All Activities",style: GoogleFonts.urbanist(
                 //           fontWeight: FontWeight.w600,
                 //           color: context.colors.scrim,
                 //           fontSize: 12.sp,
                 //         ),),
                 //         SvgPicture.asset(
                 //           "assets/icons/arrow_down.svg"
                 //         )
                 //       ],
                 //     ),
                 //   ),
                 // ),
               ],
             ),
             Divider(thickness: 1,color: context.colors.dividerLight,),

             //! activities_grid:
             BlocBuilder<ActivityCountBloc,ActivityCountState>(
               builder: (context,state) {
                 if(state is ActivityCountLoaded) {
                   final emojiCounts = <String, int> {};
                   final emojiLabels = <String, String> {};

                   for (final activity in state.activities) {
                     final emoji = activity.emojiIcon;
                     emojiCounts[emoji] = (emojiCounts[emoji] ?? 0) +1;
                     emojiLabels[emoji] = activity.emojiText;
                   }
                   final items = emojiCounts.entries
                       .map((e) => ActivityCountItem(
                     emoji: e.key,
                     label: emojiLabels[e.key] ?? '',
                     value: e.value,
                   ))
                       .toList()
                     ..sort((a, b) => b.value.compareTo(a.value));

                   final int crossAxisCount = 4;
                   final int maxToShow = rowsToShow * crossAxisCount;
                   final displayedItems = showAll
                       ? items
                       : items.take(maxToShow).toList();

                   return Column(
                     children:[
                       GridView.builder(
                       shrinkWrap: true,
                       physics: const NeverScrollableScrollPhysics(),
                       gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                         crossAxisCount: crossAxisCount,
                         crossAxisSpacing: 5,
                         mainAxisSpacing: 10,
                         childAspectRatio: 0.85,
                       ),
                       itemCount: displayedItems.length,
                       itemBuilder: (context, index) {
                         final item = displayedItems[index];
                         return Column(
                           children: [
                             Stack(
                               clipBehavior: Clip.none,
                               children: [
                                 Container(
                                   padding: const EdgeInsets.all(8),
                                   decoration: BoxDecoration(
                                     shape: BoxShape.circle,
                                     border: Border.all(
                                       color: context.colors.border,
                                       width: 1,
                                     ),
                                   ),
                                   child: Text(item.emoji, style:  const TextStyle(fontSize: 26)),
                                 ),
                                 Positioned(
                                   top: -7,
                                   right: -7,
                                   child: Container(
                                     padding: const EdgeInsets.all(10),
                                     alignment: Alignment.center,
                                     decoration: BoxDecoration(
                                       shape: BoxShape.circle,
                                       color: context.colors.primary,
                                     ),
                                     child: Text(
                                       item.value.toString(),
                                       style: GoogleFonts.urbanist(
                                         color: context.colors.onPrimary,
                                         fontSize: 12.sp,
                                         fontWeight: FontWeight.w500,
                                       ),
                                     ),
                                   ),
                                 ),

                               ],
                             ),
                             Text(
                               item.label,
                               style:  GoogleFonts.urbanist(
                                   fontWeight: FontWeight.w500,
                                   color: context.colors.greyScale,
                                   fontSize: 15.sp
                               ),
                               textAlign: TextAlign.center,
                               maxLines: 1,
                               overflow: TextOverflow.ellipsis,
                             ),
                           ],
                         );
                       },
                     ),

                       //! show_more:
                       if (items.length > maxToShow)
                         TextButton(
                           onPressed: () =>
                               setState(() => showAll = !showAll),
                           child: Text(
                             showAll ? 'Show Less' : 'Show More',
                             style: GoogleFonts.urbanist(
                               fontWeight: FontWeight.w600,
                               color: context.colors.primary,
                               fontSize: 16.sp,
                             ),
                           ),
                         ),
                 ],
                   );

                 } else if (state is ActivityCountLoading) {
                   return const Center(child: CircularProgressIndicator(),);
                 } else if(state is ActivityCountError) {
                   return Center(child: Text(state.message));
                 }
                 return const SizedBox();
               }
             ),
           ],
         ),
           ),
     );
  }
}