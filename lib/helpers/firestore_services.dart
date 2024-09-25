import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:mood_tracker/models/activity.dart';
import 'package:mood_tracker/models/activity_item.dart';
import 'package:mood_tracker/models/color.dart';
import 'package:mood_tracker/models/colors.dart';
import 'package:mood_tracker/models/imoji.dart';
import 'package:mood_tracker/models/imoji_item.dart';
import 'package:mood_tracker/models/social.dart';

class FirestoreServices {
  final CollectionReference _imojisCollection =
      FirebaseFirestore.instance.collection('imojis');

  final CollectionReference _colorCollection =
      FirebaseFirestore.instance.collection('colors');

  final CollectionReference _activityCollection =
      FirebaseFirestore.instance.collection('activities');

  final CollectionReference _socialCollection =
      FirebaseFirestore.instance.collection('social');

  Stream<List<Imoji>> getImojis() {
    return _imojisCollection.orderBy("order").snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

        return Imoji(
            id: doc.id,
            name: data['name'],
            isPerimium: data['is_perimium'] ?? false);
      }).toList();
    });
  }

  Stream<List<ImojiItem>> getImojiItems(id) {
    return _imojisCollection
        .doc(id)
        .collection("imoji_sets")
        .orderBy("mark")
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        Map<String, dynamic> data = doc.data();

        return ImojiItem(mark: data['mark'], svg: data['svg']);
      }).toList();
    });
  }

  Stream<List<Colors>> getColors() {
    return _colorCollection.orderBy("order").snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

        return Colors(
            id: doc.id,
            name: data['name'],
            isPerimium: data['is_perimium'] ?? false);
      }).toList();
    });
  }

  Stream<List<ColorItem>> getColorItems(id) {
    return _colorCollection
        .doc(id)
        .collection("color")
        .orderBy("mark")
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        Map<String, dynamic> data = doc.data();

        return ColorItem(mark: data['mark'], hex: data['hex']);
      }).toList();
    });
  }

  Stream<List<Activity>> getActivities() {
    return _activityCollection.orderBy("order").snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

        return Activity(id: doc.id, name: data['name']);
      }).toList();
    });
  }

  Stream<List<ActivityItem>> getActivtyItems(id) {
    return _activityCollection
        .doc(id)
        .collection("activity_items")
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        Map<String, dynamic> data = doc.data();

        return ActivityItem(name: data['name'], icon: data['icon']);
      }).toList();
    });
  }

  Stream<List<Social>> getSocials() {
    return _socialCollection.orderBy("order").snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

        return Social(id: doc.id, name: data['name'], icon: data["icon"]);
      }).toList();
    });
  }
}
