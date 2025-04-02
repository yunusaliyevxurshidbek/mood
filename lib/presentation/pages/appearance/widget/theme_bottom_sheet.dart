import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';


class AppearanceThemeBottomSheet extends StatefulWidget {
  const AppearanceThemeBottomSheet({super.key});

  static void show(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(8.r)),
      ),
      builder: (context) => const AppearanceThemeBottomSheet(),
    );
  }

  @override
  _AppearanceThemeBottomSheetState createState() => _AppearanceThemeBottomSheetState();
}

class _AppearanceThemeBottomSheetState extends State<AppearanceThemeBottomSheet> {
  String selectedTheme = 'light';

  final List<(String, ThemeMode)> _themes = const [
    ("Dark",ThemeMode.dark),
    ("Light",ThemeMode.light),
    ("System",ThemeMode.system),
  ];



  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(right: 24, left: 24, top: 15, bottom: 36),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('Choose Theme',
              style: GoogleFonts.urbanist(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w700,
                  color: context.colors.scrim)),
          const SizedBox(
            height: 10,
          ),


          Divider(
            thickness: 1,
            color: context.colors.dividerLight,
          ),


          _buildRadioTile('System Default', 'system'),
          _buildRadioTile('Light', 'light'),
          _buildRadioTile('Dark', 'dark'),

          Divider(
            thickness: 1,
            color: context.colors.dividerLight,
          ),

          const SizedBox(
            height: 10,
          ),



          Row(
            spacing: 15,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(100.r),
                      color: context.colors.secondary,
                    ),
                    child: Text('Cancel',
                        style: GoogleFonts.urbanist(
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w700,
                          color: context.colors.primary,
                        )),
                  ),
                ),
              ),
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    Navigator.pop(context, selectedTheme);         // TODO: Saqlash
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(100.r),
                      color: context.colors.primary,
                    ),
                    child: Text('OK',
                        style: GoogleFonts.urbanist(
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w700,
                          color: context.colors.onPrimary,
                        )),
                  ),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildRadioTile(String title, String value) {
    return RadioListTile(
      title: Text(title,
          style: GoogleFonts.urbanist(
              fontSize: 18.sp,
              fontWeight: FontWeight.w500,
              color: context.colors.scrim)),
      value: value,
      groupValue: selectedTheme,
      onChanged: (val) {
        setState(() {
          selectedTheme = val.toString();
        });
      },
      fillColor: WidgetStateProperty.resolveWith<Color>(
            (Set<WidgetState> states) {
          return states.contains(WidgetState.selected)
              ? context.colors.primary
              : context.colors.primary;
        },
      ),
    );
  }
}