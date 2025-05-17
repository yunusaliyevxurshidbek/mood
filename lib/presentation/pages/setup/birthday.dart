import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';
import '../../blocs/setup/setup_bloc.dart';
import '../../blocs/setup/setup_event.dart';

class Birthday extends StatelessWidget {
  const Birthday({super.key});

  @override
  Widget build(BuildContext context) {
    final selectedAge = context.watch<SetupBloc>().state.age;
    final controller =
        FixedExtentScrollController(initialItem: selectedAge - 5);

    return Container(
      alignment: Alignment.topCenter,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          Text(
            "How old are you?",
            textAlign: TextAlign.center,
            style: GoogleFonts.urbanist(
              fontSize: 24.sp,
              fontWeight: FontWeight.w700,
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 5, bottom: 20),
            child: Text(
              "We'd like to know more about you.",
              textAlign: TextAlign.center,
              style: GoogleFonts.urbanist(
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          SizedBox(
            height: 0.5.sh,
            width: 1.sw,
            child: Stack(
              alignment: Alignment.center,
              children: [
                CupertinoPicker(
                  itemExtent: 60.0,
                  scrollController: controller,
                  backgroundColor: Colors.transparent,
                  selectionOverlay: Padding(
                    padding:
                        const EdgeInsetsDirectional.symmetric(horizontal: 80),
                    child: Container(
                      decoration: BoxDecoration(
                        border: Border(
                          top: BorderSide(
                              width: 2,
                              color: context.colors.primary.withOpacity(0.8)),
                          bottom: BorderSide(
                              width: 2,
                              color: context.colors.primary.withOpacity(0.8)),
                        ),
                      ),
                    ),
                  ),
                  onSelectedItemChanged: (int index) {
                    final newAge = index + 5;
                    context.read<SetupBloc>().add(UpdateAge(newAge));
                  },
                  children: List<Widget>.generate(96, (i) {
                    final age = i + 5;
                    return Center(
                      child: Text(
                        "$age",
                        style: GoogleFonts.urbanist(
                          height: 1.5,
                          color: selectedAge == age
                              ? context.colors.primary
                              : context.colors.scrim,
                          fontSize: 24.sp,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    );
                  }),
                ),
                Positioned(
                  left: MediaQuery.of(context).size.width / 2,
                  child: Text(
                    "years",
                    style: GoogleFonts.urbanist(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w500,
                      color: context.colors.scrim,
                    ),
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
