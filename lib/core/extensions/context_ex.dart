import 'package:flutter/cupertino.dart';

extension ContextEx on BuildContext {
  double getWidth() => MediaQuery.sizeOf(this).width;
  double getHeight() => MediaQuery.sizeOf(this).height;
}
