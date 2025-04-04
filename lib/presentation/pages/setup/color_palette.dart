import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';
import 'package:mood_tracker/presentation/blocs/setup/setup_bloc.dart';
import 'package:mood_tracker/presentation/blocs/setup/setup_event.dart';
import 'package:mood_tracker/presentation/blocs/setup/setup_state.dart';
import '../../../data/helpers/firestore_services.dart';

class ColorPalette extends StatelessWidget {
  const ColorPalette({super.key});

  @override
  Widget build(BuildContext context) {
    final FirestoreServices _firestoreServices = FirestoreServices();

    return BlocBuilder<SetupBloc, SetupState>(
      builder: (context, state) {
        return StreamBuilder(
          stream: _firestoreServices.getColors(),
          builder: (context, snapshot) {
            return Container(
              alignment: Alignment.topCenter,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: <Widget>[
                  Text(
                    "Choose your color palette",
                    textAlign: TextAlign.center,
                    style: GoogleFonts.urbanist(
                      fontSize: 24.sp,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 5, bottom: 30),
                    child: Text(
                      "Customize your emoji theme. Pick the colors you like best.",
                      textAlign: TextAlign.center,
                      style: GoogleFonts.urbanist(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: StreamBuilder(
                      stream: _firestoreServices.getImojis(),
                      builder: (context, snapshot) {
                        if (snapshot.hasData) {
                          return StreamBuilder(
                            stream: _firestoreServices.getImojiItems(snapshot.data![0].id),
                            builder: (context, snapshot) {
                              if (snapshot.hasData) {
                                return Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: snapshot.data!.map((data) {
                                    return SvgPicture.string(
                                      data.svg,
                                      width: 0.14.sw,
                                      height: 0.14.sw,
                                    );
                                  }).toList(),
                                );
                              }
                              return const SizedBox();
                            },
                          );
                        }
                        return const SizedBox();
                      },
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 25),
                    child: Divider(
                      color: Color(0xffEEEEEE),
                    ),
                  ),
                  if (snapshot.hasData)
                    Column(
                      children: snapshot.data!.map<Widget>((color) {
                        final isSelected = color.id == state.colorPaletteId;

                        return GestureDetector(
                          onTap: () {
                            context.read<SetupBloc>().add(UpdateColorPalette(color.id));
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
                                    child: StreamBuilder(
                                      stream: _firestoreServices.getColorItems(color.id),
                                      builder: (context, snapshot) {
                                        if (snapshot.hasData) {
                                          return Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: snapshot.data!.map((data) {
                                              return Container(
                                                width: 0.12.sw,
                                                height: 0.12.sw,
                                                decoration: BoxDecoration(
                                                  color: Color(int.parse("0xff${data.hex}")),
                                                  borderRadius: BorderRadius.circular(0.12.sw),
                                                ),
                                              );
                                            }).toList(),
                                          );
                                        }
                                        return const SizedBox();
                                      },
                                    ),
                                  ),
                                ),
                                if (color.isPerimium)
                                  Positioned(
                                    top: 0,
                                    right: 0,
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
                    ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
