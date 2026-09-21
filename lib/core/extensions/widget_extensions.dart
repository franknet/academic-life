import 'package:flutter/material.dart';

extension PaddingExtension on Widget {
  Widget withPadding(EdgeInsetsGeometry padding) {
    return Padding(padding: padding, child: this);
  }

  Widget withMargin(EdgeInsetsGeometry margin) {
    return Container(margin: margin, child: this);
  }

  Widget centered() {
    return Center(child: this);
  }

  Widget expanded() {
    return Expanded(child: this);
  }

  Widget safeArea() {
    return SafeArea(child: this);
  }
}
