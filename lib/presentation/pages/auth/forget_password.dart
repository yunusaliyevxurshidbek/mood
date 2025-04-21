import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';
import 'package:mood_tracker/presentation/blocs/forgot_password/forgot_bloc.dart';
import 'package:mood_tracker/presentation/blocs/forgot_password/forgot_state.dart';
import '../../../core/constants/light_mode.dart';
import '../../blocs/forgot_password/forgot_event.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/email_input.dart';


class ForgetPassword extends StatefulWidget {
  const ForgetPassword({super.key});

  @override
  State<ForgetPassword> createState() => _ForgetPasswordState();
}

class _ForgetPasswordState extends State<ForgetPassword> {
  final TextEditingController emailController = TextEditingController();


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
              "Forgot Your Password? 🔑 ",
              style: GoogleFonts.urbanist(
                  fontSize: 24.sp, fontWeight: FontWeight.w600),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Text(
                "Enter the email associated with your Lumio account below. We’ll send you an OTP code to reset your password.",
                style: GoogleFonts.urbanist(
                    fontWeight: FontWeight.w500,
                    fontSize: 14.sp,
                    color: Colors.black.withOpacity(0.5)),
              ),
            ),
            const SizedBox(
              height: 15,
            ),
            EmailInput(
                controller: emailController,
                title: "Your Registered Email",
                onChanged: (text) {}
            ),
          ],
        ),
      ),
      bottomNavigationBar: BlocConsumer<ForgotPasswordBloc,ForgotPasswordState>(
        listener: (context,state) {
          if(state is ForgotPasswordOtpSent) {
            context.push(
                "/otp_vertification",
                extra: emailController.text);
          } else if(state is ForgotPasswordFailure){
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
                context.read<ForgotPasswordBloc>().add(
                  ForgotPasswordRequested(emailController.text),
                );
              },
              child: CustomButton(
                text: state is ForgotPasswordLoading ? "Sending..." : "Send OTP Code",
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
