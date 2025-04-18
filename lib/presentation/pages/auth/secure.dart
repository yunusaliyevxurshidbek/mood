import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';

import '../../blocs/forgot_password/forgot_bloc.dart';
import '../../blocs/forgot_password/forgot_event.dart';
import '../../blocs/forgot_password/forgot_state.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/password_input.dart';


class Secure extends StatefulWidget {
  final String? email;

  const Secure({super.key, this.email});

  @override
  State<Secure> createState() => _SecureState();
}

class _SecureState extends State<Secure> {
  final TextEditingController newPasswordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  String newPassword = "";
  String confirmPassword = "";

  @override
  void dispose() {
    newPasswordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: Padding(
          padding: const EdgeInsets.only(left: 15),
          child: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => context.pop(context),
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.only(left: 24.sp, right: 24.sp),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              "Secure Your Account 🔒",
              style: GoogleFonts.urbanist(
                  fontSize: 24.sp, fontWeight: FontWeight.w600),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Text(
                "Enter a new password for your Lumio account below. Make sure it's secure and easy for you to remember.",
                style: GoogleFonts.urbanist(
                    fontWeight: FontWeight.w500,
                    fontSize: 14.sp,
                    color: Colors.black.withOpacity(0.5)),
              ),
            ),
            const SizedBox(
              height: 15,
            ),
            PasswordInput(
              text: "New Password",
              controller: newPasswordController,
              onChanged: (text) {},
            ),
            const SizedBox(
              height: 15,
            ),
            PasswordInput(
                text: "Confirm New Password",
                controller: confirmPasswordController,
                onChanged: (text) {}
            ),
          ],
        ),
      ),
      bottomNavigationBar: BlocConsumer<ForgotPasswordBloc, ForgotPasswordState>(
        listener: (context, state) {
          if (state is ForgotPasswordSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text("Password updated successfully!")),
            );
            context.push("/success_auth");
          } else if (state is ForgotPasswordFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.errorMessage)),
            );
          }
        },
        builder: (context, state) {
          return Container(
            padding: const EdgeInsets.only(left: 24, right: 24, bottom: 36),
            child: GestureDetector(
              onTap: () {
                final newPassword = newPasswordController.text.trim();
                final confirmPassword = confirmPasswordController.text.trim();

                if (newPassword.isEmpty || confirmPassword.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Please fill all fields!")),
                  );
                  return;
                }

                if (newPassword != confirmPassword) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Passwords do not match!")),
                  );
                  return;
                }

                context.read<ForgotPasswordBloc>().add(
                  ResetPasswordRequested(
                    email: widget.email.toString(),
                    newPassword: newPassword,
                  ),
                );
              },
              child: CustomButton(
                text: state is ForgotPasswordLoading ? "Saving..." : "Save New Password",
                bgColor: context.colors.primary,
                color: context.colors.onPrimary,

              ),
            ),
          );

        },
      ),
    );
  }
}
