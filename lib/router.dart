import 'package:go_router/go_router.dart';
import 'package:mood_tracker/pages/account_security/account_security.dart';
import 'package:mood_tracker/pages/appearance/appearance.dart';
import 'package:mood_tracker/pages/daily_reminder/daily_reminder.dart';
import 'package:mood_tracker/pages/favorites/favorites.dart';
import 'package:mood_tracker/pages/gallery/gallery.dart';
import 'package:mood_tracker/pages/auth/auth.dart';
import 'package:mood_tracker/pages/auth/forget_password.dart';
import 'package:mood_tracker/pages/auth/sign_in.dart';
import 'package:mood_tracker/pages/auth/sign_up.dart';
import 'package:mood_tracker/pages/calendar_detail/calendar_detail.dart';
import 'package:mood_tracker/pages/help/menus/privacy_plicy.dart';
import 'package:mood_tracker/pages/help/menus/terms_service.dart';
import 'package:mood_tracker/pages/help/support.dart';
import 'package:mood_tracker/pages/loader/loader.dart';
import 'package:mood_tracker/pages/main/main.dart';
import 'package:mood_tracker/pages/manage_activities/manage_activities.dart';
import 'package:mood_tracker/pages/mood_colors/mood_colors.dart';
import 'package:mood_tracker/pages/mood_tracker/mood_tracker.dart';
import 'package:mood_tracker/pages/payment_methods/payment_methods.dart';
import 'package:mood_tracker/pages/personal_info/personal_info.dart';
import 'package:mood_tracker/pages/preferences/preferences.dart';
import 'package:mood_tracker/pages/setup/setup.dart';
import 'package:mood_tracker/pages/splash/splash.dart';
import 'package:mood_tracker/pages/subscription/subscription.dart';

final router = GoRouter(
  initialLocation: "/loader",
  routes: [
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
      builder: (context, state) => const ForgetPassword(),
    ),
    GoRoute(
      name: 'auth',
      path: '/auth',
      builder: (context, state) => const Auth(),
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
      builder: (context, state) =>  Favorites(),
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
      builder: (context, state) =>  ManageActivities(),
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
  ],
);
