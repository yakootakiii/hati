import 'package:flutter/material.dart';

abstract final class WebLayout {
  static const railBreakpoint = 640.0;
  static const sidebarBreakpoint = 1024.0;
  static const dashboardBreakpoint = 740.0;
  static const workspaceBreakpoint = 760.0;
  static const maxContent = 1440.0;
  static const formWidth = 600.0;

  static EdgeInsets gutters(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final inset = width < railBreakpoint
        ? 16.0
        : width < sidebarBreakpoint
        ? 24.0
        : 32.0;
    return EdgeInsets.fromLTRB(inset, 16, inset, 32);
  }
}
