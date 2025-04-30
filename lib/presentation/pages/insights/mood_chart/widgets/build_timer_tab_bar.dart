import 'package:flutter/material.dart';

Widget buildTab(BuildContext context, String text, {bool isSelected = false}) {
  final colors = Theme.of(context).colorScheme;
  return Tab(
    child: Container(
      alignment: Alignment.center,
      height: 42,
      decoration: BoxDecoration(
        color: isSelected ? colors.primary : colors.onSecondary,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: isSelected ? colors.onPrimary : colors.scrim,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
  );
}
