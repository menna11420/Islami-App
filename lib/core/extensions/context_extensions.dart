import 'package:flutter/cupertino.dart';

extension ContextExtensions on BuildContext {
  double get getHeight => MediaQuery.sizeOf(this).height;
  double get getWidth => MediaQuery.sizeOf(this).width;

}