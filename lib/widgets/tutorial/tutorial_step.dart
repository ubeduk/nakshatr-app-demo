import 'package:flutter/material.dart';

/// A single stop in a coach-mark tour. [key] is the widget to spotlight —
/// leave it null for a full-screen intro/outro step with no cutout.
class TutorialStep {
  const TutorialStep({
    this.key,
    required this.title,
    required this.description,
    this.icon,
  });

  final GlobalKey? key;
  final String title;
  final String description;
  final IconData? icon;
}
