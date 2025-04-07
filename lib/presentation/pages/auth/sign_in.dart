import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/light_mode.dart';
import '../../blocs/sign_in/signin_bloc.dart';
import '../../blocs/sign_in/signin_event.dart';
import '../../blocs/sign_in/signin_state.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/email_input.dart';
import '../../widgets/password_input.dart';
import '../../widgets/social_button.dart';


class SignIn extends StatefulWidget {
  const SignIn({super.key});

  @override
  State<SignIn> createState() => _SignInState();
}

class _SignInState extends State<SignIn> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool isChecked = false;
  String email = "";
  String password = "";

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
            onPressed: () => context.pop(true),
          ),
        ),
      ),
      body: BlocListener<SignInBloc, SignInState>(
        listener: (context,state) async{
          if (state is SignInLoading) {
            showDialog(
              context: context,
              barrierDismissible: false,
              builder: (context) => Center(child: CircularProgressIndicator()),
            );
          } else if (state is SignInSuccess) {
            Navigator.pop(context);

            final user = FirebaseAuth.instance.currentUser;

            if (user != null) {
              final userDoc = await FirebaseFirestore.instance
                  .collection('users')
                  .doc(user.uid)
                  .get();

              final userData = userDoc.data();

              if (userData == null || (userData['name'] as String?)!.isEmpty ?? true) {
                context.go('/setup');
              } else {
                context.go('/');
              }
            } else {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("Check your details!")),
              );
            }
          } else if (state is SignInFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.errorMessage)),
            );
            Navigator.pop(context);
          }
        },
        child: SingleChildScrollView(
          padding: EdgeInsets.only(left: 24.sp, right: 24.sp),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                "Welcome Back! 👋",
                style: GoogleFonts.urbanist(
                    fontSize: 24.sp, fontWeight: FontWeight.w600),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: Text(
                  "Continue tracking your mood and earning badges",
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
                onChanged: (text) {
                  setState(() {
                    email = text;
                  });
                },
              ),
              const SizedBox(
                height: 15,
              ),
              PasswordInput(
                controller: passwordController,
                onChanged: (text) {
                  setState(() {
                    password = text;
                  });
                },
              ),
              const SizedBox(
                height: 15,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                mainAxisSize: MainAxisSize.max,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      Checkbox(
                        onChanged: (checked) {
                          setState(() {
                            isChecked = checked ?? false;
                          });
                        },
                        value: isChecked,
                        checkColor: Colors.white,
                        activeColor: LightMode.main,
                      ),
                      Material(
                          color: Colors.transparent,
                          child: InkWell(
                            onTap: () {
                              setState(() {
                                isChecked = !isChecked;
                              });
                            },
                            child: Text(
                              "Remember me",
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
                          context.go("/forgot");
                        },
                        child: Text(
                          "Forgot Password?",
                          style: GoogleFonts.urbanist(
                              color: LightMode.main,
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w600),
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
                    padding: const EdgeInsets.symmetric(horizontal: 10),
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
                    onClick: () {
                      context.read<SignInBloc>().add(GoogleSignUpRequested());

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
                    onClick: () {
                      context.read<SignInBloc>().add(FacebookSignUpRequested());

                    },
                    icon: "assets/images/facebook.png",
                  )
                ],
              )
            ],
          ),
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.only(left: 24, right: 24, bottom: 36),
        child: CustomButton(
          onClick: () {
            context.read<SignInBloc>().add(SignInRequested(
                email: emailController.text,
                password: passwordController.text));
          },
          text: "Sign In",
          bgColor: LightMode.main,
          color: Colors.white,
        ),
      ),
    );
  }
  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}
