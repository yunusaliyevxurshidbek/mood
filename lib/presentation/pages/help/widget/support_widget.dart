import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';
import '../menus/contact_support.dart';
import '../menus/faq_page.dart';
import '../menus/privacy_plicy.dart';
import '../menus/terms_service.dart';
import 'list_of_texts.dart';

class SupportWidget extends StatefulWidget {
  const SupportWidget({super.key});

  @override
  State<SupportWidget> createState() => _SupportWidgetState();
}

class _SupportWidgetState extends State<SupportWidget> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        spacing: 20,
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8.r),
              color: context.colors.onPrimary,
            ),
            child: Column(
              spacing: 15,
              children: [
                ListOfTexts(
                  name: "FAQ",
                  page: () => const FaqPage(),
                ),
                ListOfTexts(
                  name: "Contact Support",
                  page: () => const ContactSupport(),
                ),
                ListOfTexts(
                  name: "Privacy policy",
                  page: () => const PrivacyPolicy(),
                ),
                ListOfTexts(
                  name: "Terms of Service",
                  page: () => const TermsService(),
                ),
                ListOfTexts(
                  name: "Partner",
                  page: () => const FaqPage(),
                ),
                ListOfTexts(
                  name: "Job Vacancy",
                  page: () => const FaqPage(),
                ),
                ListOfTexts(
                  name: "Accessibility",
                  page: () => const FaqPage(),
                ),
                ListOfTexts(
                  name: "Feedback",
                  page: () => const FaqPage(),
                ),
                ListOfTexts(
                  name: "About us",
                  page: () => const FaqPage(),
                ),
                ListOfTexts(
                  name: "Rate us",
                  page: () => const FaqPage(),
                ),
                ListOfTexts(
                  name: "Visit Our Website",
                  page: () => const FaqPage(),
                ),
                ListOfTexts(
                  name: "Follow us on Social Media",
                  page: () => const FaqPage(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
