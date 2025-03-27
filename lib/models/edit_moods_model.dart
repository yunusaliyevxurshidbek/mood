import 'dart:ui';

class EditMoodsModel {
  final List<Color> colors;
  bool isSelected;
  final bool isPremium;

  EditMoodsModel({required this.colors, this.isSelected = false, this.isPremium = false});
}
