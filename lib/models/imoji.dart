import 'package:mood_tracker/models/imoji_item.dart';

class Imoji {
  Imoji(
      {required this.name,
      this.isPerimium = false,
      this.imojis = const [],
      required this.id});

  final String name;
  final String id;
  final bool isPerimium;
  final List<ImojiItem> imojis;
}
