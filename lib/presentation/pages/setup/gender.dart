import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';
import '../../../core/constants/light_mode.dart';
import '../../blocs/setup/setup_bloc.dart';
import '../../blocs/setup/setup_event.dart';

class Gender extends StatelessWidget {
  const Gender({super.key});

  @override
  Widget build(BuildContext context) {
    final selectedGender = context.read<SetupBloc>().state.gender;

    void _selectGender(String gender) {
      context.read<SetupBloc>().add(UpdateGender(gender));
    }

    return Container(
      alignment: Alignment.topCenter,
      height: 0.6.sh,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          Column(
            children: <Widget>[
              Text(
                "What is your gender?",
                textAlign: TextAlign.center,
                style: GoogleFonts.urbanist(
                    fontSize: 24.sp, fontWeight: FontWeight.w700),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 5, bottom: 20),
                child: Text(
                  "Help us tailor your experience.",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.urbanist(
                      fontSize: 14.sp, fontWeight: FontWeight.w500),
                ),
              ),
            ],
          ),
          Column(
            children: <Widget>[
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: <Widget>[
                  GestureDetector(
                    onTap: () => _selectGender("Male"),
                    child: Column(
                      children: <Widget>[
                        Container(
                          width: 124,
                          height: 124,
                          margin: const EdgeInsets.only(bottom: 20),
                          decoration: BoxDecoration(
                            color: selectedGender == "Male"
                                ? LightMode.main
                                : Colors.transparent,
                            border: Border.all(
                                width: 1,
                                color: selectedGender == "Male"
                                    ? Colors.transparent
                                    : const Color(0xffeeeeee)),
                            borderRadius: BorderRadius.circular(124),
                          ),
                          alignment: Alignment.center,
                          child: SvgPicture.asset(
                            "assets/icons/man_icon.svg",
                            color: selectedGender == "Male"
                                ? context.colors.onPrimary
                                : context.colors.scrim,
                            width: 60,
                          ),
                        ),
                        Text(
                          "Male",
                          textAlign: TextAlign.center,
                          style: GoogleFonts.urbanist(
                              color: selectedGender == "Male"
                                  ? LightMode.main
                                  : const Color(0xff212121),
                              fontSize: 24.sp,
                              fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),
                  ),
                  GestureDetector(
                    onTap: () => _selectGender("Female"),
                    child: Column(
                      children: <Widget>[
                        Container(
                          width: 124,
                          height: 124,
                          margin: const EdgeInsets.only(bottom: 20),
                          decoration: BoxDecoration(
                            color: selectedGender == "Female"
                                ? LightMode.main
                                : Colors.transparent,
                            border: Border.all(
                                width: 1,
                                color: selectedGender == "Female"
                                    ? Colors.transparent
                                    : const Color(0xffeeeeee)),
                            borderRadius: BorderRadius.circular(124),
                          ),
                          alignment: Alignment.center,
                          child: SvgPicture.asset(
                            "assets/icons/woman_icon.svg",
                            color: selectedGender == "Female"
                                ? context.colors.onPrimary
                                : context.colors.scrim,
                            width: 60,
                          ),
                        ),
                        Text(
                          "Female",
                          textAlign: TextAlign.center,
                          style: GoogleFonts.urbanist(
                              color: selectedGender == "Female"
                                  ? LightMode.main
                                  : const Color(0xff212121),
                              fontSize: 24.sp,
                              fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.only(top: 50),
                child: InkWell(
                  borderRadius: BorderRadius.circular(100),
                  onTap: () => _selectGender("Prefer not to say"),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        vertical: 10, horizontal: 24),
                    decoration: BoxDecoration(
                        border: Border.all(
                            width: 1, color: const Color(0xffe0e0e0)),
                        borderRadius: BorderRadius.circular(100),
                        color: selectedGender == "Prefer not to say"
                            ? context.colors.primary
                            : context.colors.onPrimary),
                    child: Text(
                      "Prefer not to say",
                      textAlign: TextAlign.center,
                      style: GoogleFonts.urbanist(
                          color: selectedGender == "Prefer not to say"
                              ? context.colors.onPrimary
                              : context.colors.scrim,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w700),
                    ),
                  ),
                ),
              )
            ],
          )
        ],
      ),
    );
  }
}
