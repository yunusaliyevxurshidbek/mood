import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';

const _widgetChannel = MethodChannel('com.mood.mood_tracker/widget');


class MoodWidget extends StatelessWidget {
  const MoodWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    final today = DateFormat('yyyy-MM-dd').format(DateTime.now());
    if (uid == null) return const Center(child: Text('Not logged in'));

    final docRef = FirebaseFirestore.instance
        .collection('users')
        .doc(uid)
        .collection('daily_activity')
        .doc(today);

    return StreamBuilder<DocumentSnapshot<Map<String, dynamic>>>(
      stream: docRef.snapshots(),
      builder: (ctx, snap) {
        String? selectedMood = snap.data?.data()?['mood'] as String?;
        final labels = ['Bad', 'Not Good', 'Okay', 'Good', 'Great'];
        final assets = [
          'assets/pack/1_1.svg',
          'assets/pack/1_2.svg',
          'assets/pack/1_3.svg',
          'assets/pack/1_4.svg',
          'assets/pack/1_5.svg',
        ];

        return Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.8),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            children: [
              Text(
                "How do you feel today?",
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: List.generate(5, (i) {
                  final isSelected = selectedMood == labels[i];
                  return GestureDetector(
                    onTap: () async {
                      await docRef.set({
                        'mood': labels[i],
                        'date': today,
                      }, SetOptions(merge: true));

                      try {
                        await _widgetChannel.invokeMethod('updateWidget', {
                          'mood': i,
                          'date': today,
                        });
                      } on PlatformException catch (e) {
                        debugPrint('Widget update failed: $e');
                      }
                    },
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: isSelected ? Colors.blue.shade100 : Colors.transparent,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        children: [
                          SvgPicture.asset(
                            assets[i],
                            width: 40,
                            height: 40,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            labels[i],
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: isSelected ? Colors.black : Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ),
            ],
          ),
        );
      },
    );
  }
}

