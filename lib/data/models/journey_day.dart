import 'mission.dart';

/// A single row in the 30-day Journey timeline. Days 1-10 and 13-30 are
/// lightweight placeholders (no full Mission/evidence data needed for the
/// demo); Days 11-12 point at the real Mission objects in DemoRepository.
class JourneyDayEntry {
  const JourneyDayEntry({
    required this.day,
    required this.title,
    required this.status,
    this.missionId,
  });

  final int day;
  final String title;
  final MissionStatus status;
  final String? missionId;
}
