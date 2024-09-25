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
import 'package:mood_tracker/pages/help/help.dart';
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
  initialLocation: '/loader',
  routes: [
    GoRoute(
      name: 'main',
      path: '/',
      builder: (context, state) => MainPage(),
    ),
    GoRoute(
      name: 'loader',
      path: '/loader',
      builder: (context, state) => Loader(),
    ),
    GoRoute(
      name: 'splash',
      path: '/splash',
      builder: (context, state) => Splash(),
    ),
    GoRoute(
      name: 'sign_in',
      path: '/sign_in',
      builder: (context, state) => SignIn(),
    ),
    GoRoute(
      name: 'sign_up',
      path: '/sign_up',
      builder: (context, state) => SignUp(),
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
      builder: (context, state) => Setup(),
    ),
    GoRoute(
      name: 'moodTracker',
      path: '/moodTracker',
      builder: (context, state) => MoodTracker(),
    ),
    GoRoute(
      name: 'calendar',
      path: '/calendar',
      builder: (context, state) => CalendarDetail(),
    ),
    GoRoute(
      name: 'favorites',
      path: '/favorites',
      builder: (context, state) => Favorites(),
    ),
    GoRoute(
      name: 'gallery',
      path: '/gallery',
      builder: (context, state) => Gallery(),
    ),
    GoRoute(
      name: 'daily_reminder',
      path: '/daily_reminder',
      builder: (context, state) => DailyReminder(),
    ),
    GoRoute(
      name: 'mood_colors',
      path: '/mood_colors',
      builder: (context, state) => MoodColors(),
    ),
    GoRoute(
      name: 'manage_activities',
      path: '/manage_activities',
      builder: (context, state) => ManageActivities(),
    ),
    GoRoute(
      name: 'preferences',
      path: '/preferences',
      builder: (context, state) => Preferences(),
    ),
    GoRoute(
      name: 'account_security',
      path: '/account_security',
      builder: (context, state) => AccountSecurity(),
    ),
    GoRoute(
      name: 'payment_methods',
      path: '/payment_methods',
      builder: (context, state) => PaymentMethods(),
    ),
    GoRoute(
      name: 'subscribtion',
      path: '/subscribtion',
      builder: (context, state) => Subscription(),
    ),
    GoRoute(
      name: 'apperance',
      path: '/apperance',
      builder: (context, state) => Appearance(),
    ),
    GoRoute(
      name: 'help',
      path: '/help',
      builder: (context, state) => Help(),
    ),
    GoRoute(
      name: 'profile',
      path: '/profile',
      builder: (context, state) => PersonalInfo(),
    ),
  ],
);
