import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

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

  Widget expanded({int? flex}) {
    return Expanded(flex: flex ?? 1, child: this);
  }

  Widget sized({double? width, double? height}) {
    return SizedBox(width: width, height: height, child: this);
  }

  Widget safeArea() {
    return SafeArea(child: this);
  }

  Widget sliver() {
    return SliverToBoxAdapter(child: this);
  }

  Widget blocBuildWhen<S, T>(bool Function(S previous, S current) buildWhen) {
    return BlocBuilder<BlocBase<S>, S>(
      buildWhen: buildWhen,
      builder: (context, state) => this,
    );
  }

  Widget blocSelector<B extends StateStreamable<S>, S, T>(
    T Function(S state) selector,
  ) {
    return BlocSelector<B, S, T>(
      selector: selector,
      builder: (context, state) => this,
    );
  }
}
