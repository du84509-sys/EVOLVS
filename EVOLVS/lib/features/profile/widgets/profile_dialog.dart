import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';

Future<void> showProfileDialog(BuildContext context, Widget dialog) async {
  final route = DialogRoute<void>(
    context: context,
    useSafeArea: false,
    barrierColor: const Color(0x290F1117),
    builder: (_) => BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 3, sigmaY: 3),
      child: SafeArea(child: dialog),
    ),
  );
  await Navigator.of(context, rootNavigator: true).push(route);
  await route.completed;
}
