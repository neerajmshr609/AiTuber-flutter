// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';

class MyBoxShadow {
  static const shadowRank = BoxShadow(
      offset: Offset(0, 0),
      blurRadius: 10,
      color: Color(0xFF595656),
      spreadRadius: 0.1);
  static const shadow02 = BoxShadow(
      offset: Offset(0, 0), blurRadius: 8, color: Color.fromARGB(127, 8, 8, 8));

  static BoxShadow shadowButton = BoxShadow(
      offset: const Offset(4, 4),
      blurRadius: 8,
      color: const Color(0xff000000).withOpacity(0.25),
      spreadRadius: 1);
  static BoxShadow shadowItemLoginBonus = BoxShadow(
      offset: const Offset(0, 0),
      blurRadius: 8,
      color: const Color(0xff000000).withOpacity(0.25),
      spreadRadius: 1);
  static List<Shadow> boderWhiteText = [
    Shadow(
        // bottomLeft
        offset: Offset(-1.5, -1.5),
        color: Colors.white),
    Shadow(
        // bottomRight
        offset: Offset(1.5, -1.5),
        color: Colors.white),
    Shadow(
        // topRight
        offset: Offset(1.5, 1.5),
        color: Colors.white),
    Shadow(
        // topLeft
        offset: Offset(-1.5, 1.5),
        color: Colors.white),
  ];
}
