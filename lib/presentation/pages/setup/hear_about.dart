import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';
import '../../../core/constants/light_mode.dart';
import '../../../data/helpers/firestore_services.dart';

class HearAbout extends StatefulWidget {
  const HearAbout({super.key});

  @override
  State<HearAbout> createState() => HearAboutState();
}

class HearAboutState extends State<HearAbout> {
  final FirestoreServices _firestoreServices = FirestoreServices();
  String? _selectedSocial;

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: _firestoreServices.getSocials(),
      builder: (context, snapshot) {
        return Container(
          alignment: Alignment.topCenter,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              Text(
                "Lastly, how did you hear about Mood?",
                textAlign: TextAlign.center,
                style: GoogleFonts.urbanist(
                    fontSize: 24.sp, fontWeight: FontWeight.w700),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 5, bottom: 30),
                child: Text(
                  "We’d love to know how you found us.",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.urbanist(
                      color: const Color(0xff616161),
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500),
                ),
              ),
              if (snapshot.hasData)
                Column(
                  children: snapshot.data!.map<Widget>((social) {
                    bool isSelected = _selectedSocial == social.id;
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          _selectedSocial = social.id;
                        });
                      },
                      child: Container(
                        width: 1.sw - 48,
                        margin: const EdgeInsets.only(bottom: 20),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                              width: 1,
                              color: isSelected
                                  ? context.colors.primary
                                  : context.colors.dividerLight,
                          )
                        ),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 12),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: <Widget>[
                            Row(
                              children: <Widget>[
                                SvgPicture.string(
                                  social.icon,
                                  width: 60,
                                ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 20),
                                  child: Text(
                                    social.name,
                                    textAlign: TextAlign.center,
                                    style: GoogleFonts.urbanist(
                                        color: const Color(0xff212121),
                                        fontSize: 16.sp,
                                        fontWeight: FontWeight.w600),
                                  ),
                                )
                              ],
                            ),
                            if (isSelected)
                              Icon(
                                Icons.check,
                                size: 32.sp,
                                color: LightMode.main,
                              ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                )
            ],
          ),
        );
      },
    );
  }
}
