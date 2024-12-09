import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/app/auth/auth_bloc.dart';
import 'package:mood_tracker/constants/light_mode.dart';
import 'package:mood_tracker/constants/splash_consts.dart';
import 'package:mood_tracker/pages/splash/components/clip_shadow.dart';
import 'package:mood_tracker/pages/splash/components/custom_container.dart';
import 'package:mood_tracker/components/custom_button.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  final PageController pageController =
      PageController(initialPage: 0, keepPage: true);
  int currentPage = 0;

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: LightMode.main,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
        ),
        body: Stack(
          children: <Widget>[
               Positioned(
                bottom: 0.5.sh,
                child: ClipShadowPath(
                  shadow: Shadow(
                      blurRadius: 24.0,
                      color: LightMode.black1.withOpacity(0.12)),
                  clipper: CustomContainer(),
                  child: Container(
                    width: 1.sw,
                    height: 60,
                    color: const Color(0xFFFFFFFF),
                  ),)),
            Positioned(
                bottom: 0,
                child: Container(
                    height: 0.5.sh,
                    width: 1.sw,
                    padding: const EdgeInsets.only(top: 20),
                    decoration: const BoxDecoration(
                      color: Color(0xFFFFFFFF),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Flexible(
                            flex: 1,
                            child: PageView.builder(
                                controller: pageController,
                                onPageChanged: (index) {
                                  setState(() {
                                    currentPage = index;
                                  });
                                },
                                itemCount: splashTitles.length,
                                itemBuilder: (context, index) {
                                  return Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 24),
                                    child: Column(
                                      children: <Widget>[
                                        Text(
                                          splashTitles[index],
                                          textAlign: TextAlign.center,
                                          style: GoogleFonts.urbanist(
                                            fontWeight: FontWeight.bold,
                                            height: 1.4,
                                            fontSize: 32.sp,
                                            color: const Color(0xff212121),
                                          ),
                                        ),
                                        Padding(
                                          padding:
                                              const EdgeInsets.only(top: 10),
                                          child: Text(
                                            splashDescriptions[index],
                                            textAlign: TextAlign.center,
                                            style: GoogleFonts.urbanist(
                                              fontWeight: FontWeight.w400,
                                              height: 1.6,
                                              fontSize: 18.sp,
                                              color:
                                                  const Color(0xff616161),
                                            ),
                                          ),
                                        )
                                      ],
                                    ),
                                  );
                                },
                            )),
                        Flexible(
                            fit: FlexFit.loose,
                            child: Padding(
                              padding: const EdgeInsets.only(top: 20),
                              child: SmoothPageIndicator(
                                  controller: pageController,
                                  count: splashTitles.length,
                                  effect: const WormEffect(
                                      dotWidth: 10,
                                      dotHeight: 10,
                                      activeDotColor: LightMode
                                          .main), // your preferred effect
                                  onDotClicked: (index) {}),
                            ))
                      ],
                    ),
                  ),
                )
          ],
        ),
        extendBody: true,
        bottomNavigationBar: Container(
          padding: const EdgeInsets.only(left: 24, right: 24, bottom: 36),
          child: currentPage == 2
              ? CustomButton(
                  text: "Let's Get Started",
                  onClick: () {
                    BlocProvider.of<AuthBloc>(context).add(AppInitialized());
                    context.replace("/loader");
                  },
                  width: 0.5.sw - 30,
                  bgColor: LightMode.main,
                  color: Colors.white,
                )
              : Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    CustomButton(
                      text: "Skip",
                      onClick: () {
                        BlocProvider.of<AuthBloc>(context)
                            .add(AppInitialized());
                        context.replace("/loader");
                      },
                      width: 0.5.sw - 30,
                      bgColor: LightMode.main.withOpacity(0.1),
                      color: LightMode.main,
                    ),
                    CustomButton(
                      text: "Continue",
                      onClick: () {
                        setState(() {
                          currentPage++;
                        });
                        pageController.animateToPage(
                          currentPage,
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                        );
                      },
                      width: 0.5.sw - 30,
                      bgColor: LightMode.main,
                      color: Colors.white,
                    )
                  ],
                ),
        ));
  }
}
