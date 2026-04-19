import 'package:edu_hub/presentation/resources/colors.dart';
import 'package:flutter/material.dart';

List<BoxShadow> kSmallShadow = [
  BoxShadow(color: kBlack.withAlpha(50), blurRadius: 3, offset: Offset(0, 1)),
  BoxShadow(color: kBlack.withAlpha(50), blurRadius: 3, offset: Offset(0, 2)),
];
List<BoxShadow> klightShadow = [
  BoxShadow(color: kBlack.withAlpha(10), blurRadius: 2, offset: Offset(0, 1)),
  BoxShadow(color: kBlack.withAlpha(10), blurRadius: 3, offset: Offset(0, 1)),
];
List<BoxShadow> kBigShadow = [
  BoxShadow(
    color: Colors.black.withAlpha(25),
    blurRadius: 15.0,
    offset: Offset(0, 10),
  ),
  BoxShadow(
    color: Colors.black.withAlpha(25),
    blurRadius: 6.0,
    offset: Offset(0, 4),
  ),
];
