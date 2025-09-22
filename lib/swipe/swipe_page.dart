import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

// 👇 Mouse scroll behavior (wheel + touch support)
class MouseScrollBehavior extends ScrollBehavior {
  const MouseScrollBehavior();

  @override
  Set<PointerDeviceKind> get dragDevices => {
    PointerDeviceKind.touch,
    PointerDeviceKind.mouse,
  };
}