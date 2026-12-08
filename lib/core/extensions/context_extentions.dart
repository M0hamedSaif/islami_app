import 'package:flutter/material.dart';

extension SizeConfig on BuildContext {
  double get width => MediaQuery.sizeOf(this).width;

  double get height => MediaQuery.sizeOf(this).height;
}
