import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';
import '../../../data/helpers/firestore_services.dart';

class EmojiTheme extends StatefulWidget {
  const EmojiTheme({super.key});

  @override
  State<EmojiTheme> createState() => Step3State();
}

class Step3State extends State<EmojiTheme> {
  final FirestoreServices _firestoreServices = FirestoreServices();
  String? selectedImojiId;

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
        stream: _firestoreServices.getImojis(),
        builder: (context, snapshot) {
          return Container(
            alignment: Alignment.topCenter,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: <Widget>[
                Text(
                  "Choose your emoji theme",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.urbanist(
                      fontSize: 24.sp, fontWeight: FontWeight.w700),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 5, bottom: 30),
                  child: Text(
                    "Make mood tracking fun. Pick the emoji theme you prefer.",
                    textAlign: TextAlign.center,
                    style: GoogleFonts.urbanist(
                        fontSize: 14.sp, fontWeight: FontWeight.w500),
                  ),
                ),
                if (snapshot.hasData)
                  Column(
                    children: snapshot.data!.map<Widget>((imoji) {
                      bool isSelected = imoji.id == selectedImojiId;

                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedImojiId = imoji.id;
                          });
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
                                  width: 1.sw - 48,
                                  height: 0.12.sw + 42,
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 20, horizontal: 24),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: StreamBuilder(
                                    stream:
                                    _firestoreServices.getImojiItems(imoji.id),
                                    builder: (context, snapshot) {
                                      if (snapshot.hasData) {
                                        return Row(
                                          mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                          children: snapshot.data!.map((data) {
                                            return SvgPicture.string(
                                              data.svg,
                                              width: 0.12.sw,
                                              height: 0.12.sw,
                                            );
                                          }).toList(),
                                        );
                                      }
                                      return const SizedBox();
                                    },
                                  ),
                                ),
                              ),
                              if (imoji.isPerimium)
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
                    }).toList(),
                  )
              ],
            ),
          );
        });
  }
}
