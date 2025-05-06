import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';
import 'package:mood_tracker/core/services/current_time_picker.dart';
import 'package:mood_tracker/presentation/blocs/feeling_seelction/feeling_selection_bloc.dart';
import 'package:mood_tracker/presentation/blocs/feeling_seelction/feeling_selection_event.dart';
import 'bmi_chart/gauges_chart.dart';

class FeelingSelectionPage extends StatefulWidget {

  const FeelingSelectionPage({super.key});
  @override
  State<FeelingSelectionPage> createState() => _FeelingSelectionPageState();
}

class _FeelingSelectionPageState extends State<FeelingSelectionPage> {
  String selectedText = "Okay";

  Color _getButtonColor(String text, BuildContext context) {
    switch (text) {
      case 'Bad':
        return const Color(0xFFF54336);
      case 'Not Good':
        return const Color(0xFFFF981F);
      case 'Okay':
        return const Color(0xFFFFC02D);
      case 'Good':
        return const Color(0xFF8BC255);
      case 'Great':
        return const Color(0xFF4AAF57);
      default:
        return context.colors.primary;
    }
  }


  @override
  Widget build(BuildContext context) {
    final moodBloc = context.read<FeelingSelectionBloc>();
    final selectedMood = context.watch<FeelingSelectionBloc>().state.selectedMood;

    final data = GoRouterState.of(context).extra as Map<String, dynamic>?;
    final selectedDate = data?['selectedDate'] ?? '';
    final tag = data?['tag'] ?? '';
    final currentTime = formatCurrentTime24();

    return Scaffold(
        backgroundColor: context.colors.onPrimary,
        appBar: AppBar(
          backgroundColor: context.colors.onPrimary,
          surfaceTintColor: context.colors.onPrimary,
          leading: Padding(
            padding: const EdgeInsets.all(20),
            child: InkWell(
              borderRadius: BorderRadius.circular(100),
              onTap: (){
                context.go("/");
              },
              child: SvgPicture.asset(
                "assets/icons/remove.svg",
              ),
            ),
          ),
          title: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 15,
            children: [
              Row(
                spacing: 5,
                children: [
                  Text(
                    "$selectedDate",
                    style: GoogleFonts.urbanist(
                      fontWeight: FontWeight.w600,
                      color: context.colors.scrim,
                      fontSize: 20.sp,
                    ),
                  ),
                  SvgPicture.asset(
                    "assets/icons/calendar.svg",
                    color: context.colors.scrim,
                  ),
                ],
              ),

              Row(
                spacing: 5,
                children: [
                  Text(
                    "$currentTime",
                    style: GoogleFonts.urbanist(
                      fontWeight: FontWeight.w600,
                      color: context.colors.scrim,
                      fontSize: 20.sp,
                    ),
                  ),
                  SvgPicture.asset(
                    "assets/icons/clock.svg",

                    color: context.colors.scrim,
                  ),
                ],
              ),

            ],
          ),
          centerTitle: true,
        ),
        body:  Stack(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24,vertical: 8),
              child: SingleChildScrollView(
                child: Column(
                  spacing: 20,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [

                    // main_text:
                    Text("How do you feel $tag day?",style: GoogleFonts.urbanist(
                      fontWeight: FontWeight.w700,
                      color: context.colors.scrim,
                      fontSize: 25.sp,
                    ),),

                    // chart:
                    BMIScreen(
                      onSelectedTextChanged: (text) {
                        moodBloc.add(MoodSelected(text));

                        setState(() {
                          selectedText = text;
                        });
                      },
                    ),


                  ],
                ),
              ),
            ),

            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                color: context.colors.onPrimary,
                child: GestureDetector(
                  onTap: () {
                    //! moodBloc.add(SaveMoodToFirestore(
                    //   DateTime.now(),
                    //   selectedMood
                    // ));
                    context.push("/daily_activity");
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 30),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(1000),
                      color: _getButtonColor(selectedText, context),
                    ),
                    child: Text(
                      "I feel $selectedText",
                      style: GoogleFonts.urbanist(
                        fontWeight: FontWeight.w700,
                        color: context.colors.onPrimary,
                        fontSize: 14.sp,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        )

    );
  }
}
