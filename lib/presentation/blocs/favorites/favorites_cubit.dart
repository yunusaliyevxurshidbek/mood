import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/models/fav_post_model.dart';

class PostCubit extends Cubit<List<Post>> {
  PostCubit() : super([]);

  void loadFakeData() {
    emit([
      Post(
        icon: "assets/icons/mood_good.svg",
        title: "Good",
        dateTime: DateTime.now(),
        tags: ["😊 Happy", "🎮 Gaming", "🍽️ Lunch", "🏖️ Swimming"],
        note: "Today was a great day! Everything went well.",
        audio: "audio.mp3",
        images: [
          "assets/images/fake_1.jpg",
          "assets/images/fake_2.jpg",
          "assets/images/fake_3.jpg",
        ],
      ),
      Post(
        icon: "assets/icons/mood_good.svg",
        title: "Productive",
        dateTime: DateTime.now(),
        tags: ["💻 Work", "📅 Planning", "☕ Coffee"],
        note: "Had a very productive day at work!",
        audio: "audio.mp3",
        images: [
          "assets/images/fake_3.jpg",
          "assets/images/fake_2.jpg",
          "assets/images/fake_1.jpg",
        ],
      ),
    ]);
  }
}
