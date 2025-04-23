import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/presentation/blocs/personal_info/personal_info_cubit.dart';
import 'package:mood_tracker/presentation/blocs/personal_info/personal_info_state.dart';

class UserPanel extends StatelessWidget {
  const UserPanel({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<PersonalInfoCubit>().state;

    return InkWell(
      onTap: () {
        context.push("/profile");
      },
      child: Container(
        width: 1.sw,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xffffffff),
          borderRadius: BorderRadius.circular(10.r),
        ),
        child: Row(
          children: <Widget>[
            _buildAvatar(state),
            const SizedBox(width: 20),
            _buildUserDetails(state),
            const Spacer(),
            _buildArrowIcon(state),
          ],
        ),
      ),
    );
  }

  Widget _buildAvatar(PersonalInfoState state) {
    if (state is UserLoaded) {
      return Container(
        padding: const EdgeInsets.all(8),
        width: 60,
        height: 60,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(60),
          border: Border.all(width: 0.5, color: Colors.grey.withOpacity(0.2)),
          color: const Color(0xFFFFFFFF),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(60),
          child: SvgPicture.asset("assets/icons/user.svg"),
        ),
      );
    } else {
      return ShaderMask(
        shaderCallback: (bounds) {
          return LinearGradient(
            colors: [
              Colors.grey[300]!,
              Colors.grey[100]!,
              Colors.grey[300]!,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            tileMode: TileMode.mirror,
          ).createShader(bounds);
        },
        child: Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(60),
          ),
        ),
      );
    }
  }

  Widget _buildUserDetails(PersonalInfoState state) {
    if (state is UserLoaded) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          Text(
            state.user.name,
            style: GoogleFonts.urbanist(
              fontSize: 15.sp,
              color: const Color(0xff212121),
              fontWeight: FontWeight.w600,
            ),
          ),
          Text(
            state.user.email,
            style: GoogleFonts.urbanist(
              fontSize: 12.sp,
              color: const Color(0xff616161),
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      );
    } else {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildShimmerBox(width: 120, height: 18),
          const SizedBox(height: 6),
          _buildShimmerBox(width: 150, height: 15),
        ],
      );
    }
  }

  Widget _buildArrowIcon(PersonalInfoState state) {
    if (state is UserLoaded) {
      return Icon(Icons.keyboard_arrow_right, size: 24.sp);
    } else {
      return _buildShimmerBox(width: 24, height: 24);
    }
  }

  Widget _buildShimmerBox({required double width, required double height}) {
    return ShaderMask(
      shaderCallback: (bounds) {
        return LinearGradient(
          colors: [
            Colors.grey[300]!,
            Colors.grey[100]!,
            Colors.grey[300]!,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          tileMode: TileMode.mirror,
        ).createShader(bounds);
      },
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(4),
        ),
      ),
    );
  }
}


