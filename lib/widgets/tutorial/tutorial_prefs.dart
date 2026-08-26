import 'package:shared_preferences/shared_preferences.dart';

/// Tracks which personas have already dismissed their first-run tour, so it
/// only auto-shows once. Kept as plain SharedPreferences (not GetX/Rx state)
/// since it's a one-time gate read at screen init, not something the UI
/// needs to react to live.
abstract class TutorialPrefs {
  TutorialPrefs._();

  static String _keyFor(String persona) => 'tutorial_seen_$persona';

  static Future<bool> hasSeen(String persona) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_keyFor(persona)) ?? false;
  }

  static Future<void> markSeen(String persona) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyFor(persona), true);
  }

  /// Clears every persona's "seen" flag — paired with Reset Demo so a fresh
  /// run of the demo shows the tour again.
  static Future<void> resetAll() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_keyFor('student'));
    await prefs.remove(_keyFor('alumni'));
    await prefs.remove(_keyFor('employer'));
  }
}
