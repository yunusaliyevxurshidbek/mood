import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:mood_tracker/presentation/pages/auth/otp_verification.dart';
import 'package:mood_tracker/presentation/pages/auth/secure.dart';
import 'package:mood_tracker/presentation/pages/auth/success_auth.dart';
import 'package:mood_tracker/presentation/pages/feeling_selection/feeling_selection_page.dart';
import 'package:mood_tracker/presentation/pages/home/home.dart';
import 'package:mood_tracker/presentation/pages/record_daily_activity/daily_activity.dart';
import 'package:mood_tracker/task_input_screen.dart';
import '../presentation/pages/account_security/account_security.dart';
import '../presentation/pages/appearance/appearance.dart';
import '../presentation/pages/auth/auth.dart';
import '../presentation/pages/auth/forget_password.dart';
import '../presentation/pages/auth/sign_in.dart';
import '../presentation/pages/auth/sign_up.dart';
import '../presentation/pages/calendar_detail/calendar_detail.dart';
import '../presentation/pages/daily_reminder/daily_reminder.dart';
import '../presentation/pages/favorites/favorites.dart';
import '../presentation/pages/gallery/gallery.dart';
import '../presentation/pages/help/menus/privacy_plicy.dart';
import '../presentation/pages/help/menus/terms_service.dart';
import '../presentation/pages/help/support.dart';
import '../presentation/pages/internet_connection/offline_page.dart';
import '../presentation/pages/loader/loader.dart';
import '../presentation/pages/main/main.dart';
import '../presentation/pages/manage_activities/manage_activities.dart';
import '../presentation/pages/mood_colors/mood_colors.dart';
import '../presentation/pages/mood_tracker/mood_tracker.dart';
import '../presentation/pages/payment_methods/payment_methods.dart';
import '../presentation/pages/personal_info/personal_info.dart';
import '../presentation/pages/preferences/preferences.dart';
import '../presentation/pages/record_daily_activity/add_more_details_main.dart';
import '../presentation/pages/setup/personalizing.dart';
import '../presentation/pages/setup/setup.dart';
import '../presentation/pages/splash/splash.dart';
import '../presentation/pages/subscription/subscription.dart';

final router = GoRouter(
  initialLocation: "/loader",
  routes: [
    GoRoute(
      name: "feeling_selection_page",
      path: "/feeling_selection_page",
      builder: (context, state) => const FeelingSelectionPage(),
    ),
    GoRoute(
      name: "home",
      path: "/home",
      builder: (context, state) => const Home(),
    ),
    GoRoute(
      name: 'main',
      path: '/',
      builder: (context, state) => const MainPage(),
    ),
    GoRoute(
      name: 'loader',
      path: '/loader',
      builder: (context, state) => const Loader(),
    ),
    GoRoute(
      name: 'splash',
      path: '/splash',
      builder: (context, state) => const Splash(),
    ),
    GoRoute(
      name: 'sign_in',
      path: '/sign_in',
      builder: (context, state) => const SignIn(),
    ),
    GoRoute(
      name: 'sign_up',
      path: '/sign_up',
      builder: (context, state) => const SignUp(),
    ),
    GoRoute(
      name: 'forgot',
      path: '/forgot',
      builder: (context, state) => ForgetPassword(),
    ),
    GoRoute(
      name: 'auth',
      path: '/auth',
      builder: (context, state) => Auth(),
    ),
    GoRoute(
      name: 'setup',
      path: '/setup',
      builder: (context, state) => const Setup(),
    ),
    GoRoute(
      name: 'moodTracker',
      path: '/moodTracker',
      builder: (context, state) => const MoodTracker(),
    ),
    GoRoute(
      name: 'calendar',
      path: '/calendar',
      builder: (context, state) => const CalendarDetail(),
    ),
    GoRoute(
      name: 'favorites',
      path: '/favorites',
      builder: (context, state) => Favorites(),
    ),
    GoRoute(
      name: 'gallery',
      path: '/gallery',
      builder: (context, state) => const Gallery(),
    ),
    GoRoute(
      name: 'daily_reminder',
      path: '/daily_reminder',
      builder: (context, state) => const DailyReminder(),
    ),
    GoRoute(
      name: 'mood_colors',
      path: '/mood_colors',
      builder: (context, state) => const MoodColors(),
    ),
    GoRoute(
      name: 'manage_activities',
      path: '/manage_activities',
      builder: (context, state) => ManageActivities(),
    ),
    GoRoute(
      name: 'preferences',
      path: '/preferences',
      builder: (context, state) => const Preferences(),
    ),
    GoRoute(
      name: 'account_security',
      path: '/account_security',
      builder: (context, state) => const AccountSecurity(),
    ),
    GoRoute(
      name: 'payment_methods',
      path: '/payment_methods',
      builder: (context, state) => const PaymentMethods(),
    ),
    GoRoute(
      name: 'subscribtion',
      path: '/subscribtion',
      builder: (context, state) => const Subscription(),
    ),
    GoRoute(
      name: 'apperance',
      path: '/apperance',
      builder: (context, state) => const AppAppearance(),
    ),
    GoRoute(
      name: 'help',
      path: '/help',
      builder: (context, state) => const Support(),
    ),
    GoRoute(
      name: 'profile',
      path: '/profile',
      builder: (context, state) => const PersonalInfo(),
    ),
    GoRoute(
      name: 'privacy',
      path: '/privacy',
      builder: (context, state) => const PrivacyPolicy(),
    ),
    GoRoute(
      name: 'terms',
      path: '/terms',
      builder: (context, state) => const TermsService(),
    ),
    GoRoute(
      name: "addmoredetails",
      path: "/addmoredetails",
      builder: (context, state) => const AddMoreDetailsPage(),
    ),
    GoRoute(
      name: "daily_activity",
      path: "/daily_activity",
      builder: (context, state) => const DailyActivity(),
    ),
    GoRoute(
      name: "otp_vertification",
      path: "/otp_vertification",
      builder: (context, state) {
        final email = state.extra as String;
        return OtpVerification(email: email);
      },
    ),
    GoRoute(
      name: "secure",
      path: "/secure",
      builder: (context, state) => const Secure(),
    ),
    GoRoute(
      name: "success_auth",
      path: "/success_auth",
      builder: (context, state) => const SuccessAuth(),
    ),
    GoRoute(
      name: "personalizing",
      path: "/personalizing",
      builder: (context, state) => const Personalizing(),
    ),
    GoRoute(
      name: "feeling_selection",
      path: "/feeling_selection",
      builder: (context, state) => const FeelingSelectionPage(),
    ),
    GoRoute(
      name: "offline_mode",
      path: "/offline_mode",
      pageBuilder: (context, state) => const MaterialPage(child: OfflinePage()),
    ),
    GoRoute(
      name: "task_input",
      path: "/task_input",
      builder: (context, state) => TaskInputScreen(),
    ),

  ],
);
