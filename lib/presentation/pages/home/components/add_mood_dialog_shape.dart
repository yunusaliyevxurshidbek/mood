import 'package:flutter/material.dart';

class AddMoodDialogShape extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    var path = Path();
    path.moveTo(0, size.height - 30);
    path.quadraticBezierTo(0.0, size.height - 10, 30.0, size.height - 10);
    path.lineTo(size.width - 15, size.height - 10);
    path.quadraticBezierTo(
        size.width - 15, size.height - 10, size.width, size.height);
    path.lineTo(size.width, 0);
    path.lineTo(0, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) {
    return false;
  }
}
