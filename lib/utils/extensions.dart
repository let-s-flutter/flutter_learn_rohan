import 'package:flutter/material.dart';
import 'breakpoints.dart';

extension ContextExtension on BuildContext {
  bool get isMobile => MediaQuery.of(this).size.width < Breakpoints.mobile;

  bool get isTablet =>
      MediaQuery.of(this).size.width >= Breakpoints.mobile &&
      MediaQuery.of(this).size.width < Breakpoints.tablet;

  bool get isDesktop => MediaQuery.of(this).size.width >= Breakpoints.tablet;
}
