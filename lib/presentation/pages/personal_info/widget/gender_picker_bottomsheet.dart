import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';
import '../../../blocs/personal_info/personal_info_cubit.dart';

class GenderPickerBottomsheet extends StatefulWidget {
  const GenderPickerBottomsheet({super.key});

  @override
  State<GenderPickerBottomsheet> createState() =>
      _GenderPickerBottomsheetState();
}

class _GenderPickerBottomsheetState extends State<GenderPickerBottomsheet> {
  void _onGenderSelected(String gender) {
    context.read<PersonalInfoCubit>().updateGender(gender);
    Navigator.pop(context, gender);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 24.h, horizontal: 16.w),
      decoration: BoxDecoration(
        color: context.colors.onPrimary,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16.r),
          topRight: Radius.circular(16.r),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 24.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Select gender:",
                style: GoogleFonts.urbanist(
                  fontWeight: FontWeight.w700,
                  color: context.colors.scrim,
                  fontSize: 20.sp,
                ),
              ),
            ],
          ),
          SizedBox(height: 16.h),
          _GenderOption(
            title: 'Male',
            onTap: () => _onGenderSelected('Male'),
          ),
          SizedBox(height: 16.h),
          Divider(height: 1, color: context.colors.dividerLight),
          SizedBox(height: 16.h),
          _GenderOption(
            title: 'Female',
            onTap: () => _onGenderSelected('Female'),
          ),
          SizedBox(height: 8.h),
        ],
      ),
    );
  }
}

class _GenderOption extends StatelessWidget {
  final String title;
  final VoidCallback onTap;

  const _GenderOption({
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8.r),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 8.w),
        child: Text(title,
            style: GoogleFonts.urbanist(
              fontWeight: FontWeight.w600,
              fontSize: 18.sp,
              color: context.colors.greyScale,
            )),
      ),
    );
  }
}
