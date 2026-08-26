class Student {
  const Student({
    required this.id,
    required this.name,
    required this.initials,
    required this.username,
    required this.about,
    required this.focusAreas,
    required this.teamId,
    required this.batchId,
    required this.currentDay,
    required this.totalDays,
    required this.currentMissionId,
  });

  final String id;
  final String name;
  final String initials;
  final String username;
  final String about;
  final List<String> focusAreas;
  final String teamId;
  final String batchId;
  final int currentDay;
  final int totalDays;
  final String currentMissionId;
}
