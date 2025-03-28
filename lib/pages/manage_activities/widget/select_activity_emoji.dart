import 'package:emoji_picker_flutter/emoji_picker_flutter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/constants/app_colors.dart';

class EmojiPickerDemo extends StatefulWidget {
  const EmojiPickerDemo({super.key});

  @override
  State<EmojiPickerDemo> createState() => _EmojiPickerDemoState();
}

class _EmojiPickerDemoState extends State<EmojiPickerDemo> {
  final TextEditingController _textController = TextEditingController();
  bool _emojiPickerVisible = false;

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Select Activity Emoji',style: GoogleFonts.urbanist(
          fontWeight:FontWeight.w700,
          color:context.colors.scrim,
          fontSize:24.sp,
        ),),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: Center(
              child: TextField(
                controller: _textController,
                decoration: const InputDecoration(
                  hintText: 'Type a message...',
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.all(16),
                ),
              ),
            ),
          ),
          _buildEmojiPicker(),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            _emojiPickerVisible = !_emojiPickerVisible;
          });
        },
        child: Icon(_emojiPickerVisible ? Icons.keyboard : Icons.emoji_emotions),
      ),
    );
  }

  Widget _buildEmojiPicker() {
    return Offstage(
      offstage: !_emojiPickerVisible,
      child: SizedBox(
        height: 350, // Custom height
        child: EmojiPicker(
          onEmojiSelected: (category, emoji) {
            _textController.text += emoji.emoji;
          },
          config: const Config(
            height: 350,
            checkPlatformCompatibility: true,
            emojiViewConfig: EmojiViewConfig(
              columns: 8,
              emojiSizeMax: 36.0,
              backgroundColor: Colors.white,
              verticalSpacing: 8,
              horizontalSpacing: 8,
              gridPadding: EdgeInsets.all(8),
              recentsLimit: 30,
              replaceEmojiOnLimitExceed: true,
              noRecents: Text(
                'No Recent Emojis',
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.grey,
                ),
                textAlign: TextAlign.center,
              ),
              loadingIndicator: CircularProgressIndicator(),
              buttonMode: ButtonMode.CUPERTINO,
            ),
            skinToneConfig: SkinToneConfig(
              // enableSkinTones: true,
              dialogBackgroundColor: Colors.white,
              indicatorColor: Colors.blueGrey,
            ),
            categoryViewConfig: CategoryViewConfig(
              tabBarHeight: 52.0,
              tabIndicatorAnimDuration: Duration(milliseconds: 200),
              initCategory: Category.SMILEYS,
              recentTabBehavior: RecentTabBehavior.POPULAR,
              extraTab: CategoryExtraTab.BACKSPACE,
              backgroundColor: Colors.white,
              indicatorColor: Colors.blue,
              iconColor: Colors.grey,
              iconColorSelected: Colors.blue,
              backspaceColor: Colors.red,
              categoryIcons: CategoryIcons(
                recentIcon: Icons.history,
                smileyIcon: Icons.emoji_emotions,
                animalIcon: Icons.pets,
                foodIcon: Icons.fastfood,
                travelIcon: Icons.flight,
                activityIcon: Icons.sports_soccer,
                objectIcon: Icons.lightbulb,
                symbolIcon: Icons.heart_broken,
                flagIcon: Icons.flag,
              ),
            ),
            bottomActionBarConfig: BottomActionBarConfig(
              showBackspaceButton: true,
              showSearchViewButton: true,
              backgroundColor: Colors.blue,
              buttonIconColor: Colors.white,
              // inputTextStyle:  TextStyle(
              //   color: Colors.white,
              //   fontSize: 16,
              // ),
              // hintTextStyle: TextStyle(
              //   color: Colors.white70,
              //   fontSize: 16,
              // ),
            ),
            searchViewConfig: SearchViewConfig(
              backgroundColor: Colors.white,
              // buttonColor: Colors.blue,
              buttonIconColor: Colors.white,
              hintText: 'Search emojis...',
            ),
          ),
        ),
      ),
    );
  }
}