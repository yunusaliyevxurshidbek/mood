import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';
import '../../../blocs/account_security/deactivate_bloc.dart';
import '../../../blocs/account_security/deactivate_event.dart';

void confirmDeactivation(BuildContext context) {
  showDialog(
    context: context,
    builder: (ctx) => AlertDialog(
      title: const Text(
        "Are you sure?",
      ),
      content: const Text("Your account will be deactivated permanently."),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(ctx),
          child: Text(
            "Cancel",
            style: GoogleFonts.urbanist(
              fontWeight: FontWeight.w600,
              fontSize: 20.sp,
              color: context.colors.scrim,
            ),
          ),
        ),
        TextButton(
          onPressed: () {
            Navigator.pop(ctx);
            context.read<AccountBloc>().add(DeactivateAccountRequested());
          },
          child: Text(
            "Deactivate",
            style: GoogleFonts.urbanist(
              fontWeight: FontWeight.w600,
              fontSize: 20.sp,
              color: context.colors.error,
            ),
          ),
        ),
      ],
    ),
  );
}
