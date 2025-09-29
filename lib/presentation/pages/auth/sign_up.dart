import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';
import 'package:mood_tracker/core/services/log_service.dart';
import 'package:mood_tracker/presentation/blocs/sign_up/signup_bloc.dart';
import 'package:mood_tracker/presentation/blocs/sign_up/signup_event.dart';
import 'package:mood_tracker/presentation/blocs/sign_up/signup_state.dart';
import '../../../core/constants/light_mode.dart';
import '../../../data/repositories/save_device_info_to_firebase.dart';
import '../../../domain/repositories/auth_repository.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/email_input.dart';
import '../../widgets/password_input.dart';
import '../../widgets/social_button.dart';

class SignUp extends StatelessWidget {
  final AuthRepository? authRepository;
  const SignUp({super.key, this.authRepository});

  void _showErrorSnackBar(BuildContext context, String message) {
    final theme = Theme.of(context);
    final colors = context.colors; // siz ishlatayotgan color extension

    final snack = SnackBar(
      behavior: SnackBarBehavior.floating,
      margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 20.0),
      elevation: 8,
      backgroundColor: colors.errorContainer, // sizning container rangi
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      duration: const Duration(seconds: 4),
      content: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Icon in a circle
          Container(
            height: 36,
            width: 36,
            decoration: BoxDecoration(
              color: colors.error.withOpacity(0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.error_outline,
              color: colors.error,
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          // Message (wraps if long)
          Expanded(
            child: Text(
              message,
              style: GoogleFonts.urbanist(
                fontWeight: FontWeight.w600,
                color: colors.error,
                fontSize: 14.sp,
              ),
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          // Optional close button
          GestureDetector(
            onTap: () => ScaffoldMessenger.of(context).hideCurrentSnackBar(),
            child: Padding(
              padding: const EdgeInsets.only(left: 12.0),
              child: Icon(
                Icons.close,
                size: 20,
                color: colors.error.withOpacity(0.9),
              ),
            ),
          ),
        ],
      ),
      action: SnackBarAction(
        label: 'OK',
        textColor: colors.error,
        onPressed: () => ScaffoldMessenger.of(context).hideCurrentSnackBar(),
      ),
    );

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(snack);
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SignUpBloc, SignUpState>(
      listener: (context, state) async {
        if (state.errorMessage != null) {
          _showErrorSnackBar(context, state.errorMessage!);

        }
        if (state.isSuccess) {
          try {
            await saveDeviceInfoToFirestore();
            LogService.i("Device info saved & Navigated to loader");
            context.go("/loader");
          } catch (e) {
            LogService.e("Error: $e");
          }
        }
      },
      builder: (context, state) {
        return Stack(
          children: [
            Scaffold(
              backgroundColor: Colors.white,
              appBar: AppBar(
                backgroundColor: Colors.transparent,
                leading: Padding(
                  padding: const EdgeInsetsDirectional.only(start: 15),
                  child: IconButton(
                    icon: const Icon(Icons.arrow_back),
                    onPressed: () => context.pop(true),
                  ),
                ),
              ),
              body: SingleChildScrollView(
                padding: EdgeInsetsDirectional.only(start: 24.sp, end: 24.sp),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      "Join Mood. Today ✨",
                      style: GoogleFonts.urbanist(
                          fontSize: 24.sp, fontWeight: FontWeight.w600),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      child: Text(
                        "Start tracking your moods and earn achievement badges.",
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
                      onChanged: (email) =>
                          context.read<SignUpBloc>().add(EmailChanged(email)),
                    ),
                    const SizedBox(
                      height: 15,
                    ),
                    PasswordInput(
                      onChanged: (password) {
                        context
                            .read<SignUpBloc>()
                            .add(PasswordChanged(password));
                      },
                    ),
                    const SizedBox(
                      height: 15,
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.max,
                      children: <Widget>[
                        Row(
                          children: <Widget>[
                            Checkbox(
                              value: state.termsAccepted,
                              onChanged: (checked) => context
                                  .read<SignUpBloc>()
                                  .add(TermsAccepted(checked ?? false)),
                              checkColor: Colors.white,
                              activeColor: context.colors.primary,
                            ),
                            Material(
                                color: Colors.transparent,
                                child: InkWell(
                                  onTap: () => context
                                      .read<SignUpBloc>()
                                      .add(TermsAccepted(!state.termsAccepted)),
                                  child: Text(
                                    "I agree to Mood ",
                                    style: GoogleFonts.urbanist(
                                        color: Colors.black,
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w500),
                                  ),
                                )),
                          ],
                        ),
                        Material(
                            color: Colors.transparent,
                            child: InkWell(
                              onTap: () {
                                context.push("/terms");
                              },
                              child: Text(
                                "Terms & Conditions.",
                                style: GoogleFonts.urbanist(
                                    color: LightMode.main,
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w500),
                              ),
                            ))
                      ],
                    ),
                    const SizedBox(
                      height: 15,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        Text(
                          "Already have an account? ",
                          style: GoogleFonts.urbanist(
                              fontSize: 14.sp, fontWeight: FontWeight.w500),
                        ),
                        Material(
                            color: Colors.transparent,
                            child: InkWell(
                              onTap: () {
                                context.push("/sign_in");
                              },
                              child: Text(
                                "Sign in",
                                style: GoogleFonts.urbanist(
                                    color: LightMode.main,
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w500),
                              ),
                            ))
                      ],
                    ),
                    const SizedBox(
                      height: 15,
                    ),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: <Widget>[
                        const Expanded(child: Divider()),
                        Padding(
                          padding: const EdgeInsetsDirectional.symmetric(
                              horizontal: 10),
                          child: Text(
                            "or continue with",
                            style: GoogleFonts.urbanist(
                                color: Colors.black.withOpacity(0.5),
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w500),
                          ),
                        ),
                        const Expanded(child: Divider()),
                      ],
                    ),
                    const SizedBox(
                      height: 15,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        SocialButton(
                          width: 80,
                          bgColor: Colors.transparent,
                          onClick: () async {
                            context
                                .read<SignUpBloc>()
                                .add(GoogleSignUpRequested());
                          },
                          icon: "assets/images/google.png",
                        ),
                        const SizedBox(
                          width: 10,
                        ),
                        SocialButton(
                          width: 80,
                          bgColor: Colors.transparent,
                          onClick: () {},
                          icon: "assets/images/apple.png",
                        ),
                        const SizedBox(
                          width: 10,
                        ),
                        SocialButton(
                          width: 80,
                          bgColor: Colors.transparent,
                          onClick: () async {
                            context
                                .read<SignUpBloc>()
                                .add(FacebookSignUpRequested());
                          },
                          icon: "assets/images/facebook.png",
                        )
                      ],
                    )
                  ],
                ),
              ),
              bottomNavigationBar: Container(
                padding: const EdgeInsetsDirectional.only(
                    start: 24, end: 24, bottom: 36),
                child: CustomButton(
                  onClick: state.isLoading
                      ? null
                      : () => context.read<SignUpBloc>().add(SignUpSubmitted()),
                  text: "Sign Up",
                  bgColor: LightMode.main,
                  color: Colors.white,
                ),
              ),
            ),
            if (state.isLoading)
              Container(
                color: Colors.black.withOpacity(0.5),
                child: const Center(
                  child: CircularProgressIndicator(),
                ),
              ),
          ],
        );
      },
    );
  }
}
