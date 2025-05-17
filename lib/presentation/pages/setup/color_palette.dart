import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';
import 'package:mood_tracker/presentation/blocs/setup/setup_bloc.dart';
import 'package:mood_tracker/presentation/blocs/setup/setup_event.dart';
import 'package:mood_tracker/presentation/pages/setup/components/shimmer_loading.dart';
import '../../../data/models/edit_moods_model.dart';
import '../../../data/repositories/fetch_palette_color.dart';
import '../../../data/repositories/fetch_selected_emoji_pack.dart';
import '../../blocs/setup/setup_state.dart';

class ColorPalette extends StatefulWidget {
  const ColorPalette({super.key});

  @override
  State<ColorPalette> createState() => _ColorPaletteState();
}

class _ColorPaletteState extends State<ColorPalette> {
  List<Color>? selectedPalette;
  String? selectedPaletteId;
  late List<EditMoodsModel> palettes = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchPalettes();
  }

  Future<void> fetchPalettes() async {
    setState(() {
      isLoading = true;
    });

    palettes = await fetchAllPalettes("R2o4tfdRhXFdD8ZoGjNL");

    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SetupBloc, SetupState>(
      builder: (context, state) {
        return FutureBuilder<List<String>>(
          future: fetchSelectedEmojiPack(state.emojiThemeId),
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
                    padding: const EdgeInsets.only(top: 5, bottom: 20),
                    child: Text(
                      "Customize your emoji theme. Pick the colors you like best.",
                      textAlign: TextAlign.center,
                      style: GoogleFonts.urbanist(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  if (snapshot.hasData)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: snapshot.data!
                          .map((svg) => Padding(
                                padding: const EdgeInsetsDirectional.symmetric(
                                    horizontal: 4),
                                child: SvgPicture.string(
                                  svg,
                                  width: 0.12.sw,
                                  height: 0.12.sw,
                                ),
                              ))
                          .toList(),
                    ),
                  const SizedBox(
                    height: 5,
                  ),
                  Divider(
                    thickness: 1,
                    color: context.colors.dividerLight,
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  if (isLoading)
                    shimmerLoading()
                  else
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: palettes.length,
                      itemBuilder: (context, index) {
                        final palette = palettes[index];
                        final isSelected = palette.isSelected;

                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              for (var p in palettes) {
                                p.isSelected = false;
                              }
                              palette.isSelected = true;
                              selectedPalette = palette.colors;
                              selectedPaletteId = palette.id;
                            });

                            context
                                .read<SetupBloc>()
                                .add(UpdateColorPalette(palette.id ?? ""));
                          },
                          child: Stack(
                            clipBehavior: Clip.none,
                            children: [
                              Container(
                                margin: const EdgeInsets.only(bottom: 10),
                                padding: const EdgeInsetsDirectional.symmetric(
                                    horizontal: 16, vertical: 20),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(8.r),
                                  border: Border.all(
                                    color: isSelected
                                        ? context.colors.primary
                                        : const Color(0xffeeeeee),
                                    width: 2,
                                  ),
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: palette.colors.map((color) {
                                    return Container(
                                      width: 40,
                                      height: 40,
                                      decoration: BoxDecoration(
                                        color: color,
                                        shape: BoxShape.circle,
                                      ),
                                    );
                                  }).toList(),
                                ),
                              ),
                              if (palette.isPremium)
                                Positioned(
                                  right: -8,
                                  top: -8,
                                  child: SvgPicture.asset(
                                    "assets/icons/crown_rounded.svg",
                                    height: 24,
                                  ),
                                ),
                            ],
                          ),
                        );
                      },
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
