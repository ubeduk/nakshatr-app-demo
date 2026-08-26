enum MissionStatus { completed, active, locked }

class Mission {
  const Mission({
    required this.id,
    required this.day,
    required this.title,
    required this.status,
    required this.summary,
    this.teamId,
    this.evidenceIds = const [],
    this.competencyIds = const [],
    this.approachIds = const [],
  });

  final String id;
  final int day;
  final String title;
  final MissionStatus status;
  final String summary;
  final String? teamId;
  final List<String> evidenceIds;
  final List<String> competencyIds;
  final List<String> approachIds;
}

class ApproachSummary {
  const ApproachSummary({
    required this.id,
    required this.missionId,
    required this.teamName,
    required this.title,
    required this.summary,
    required this.discovery,
    this.keySteps = const [],
  });

  final String id;
  final String missionId;
  final String teamName;
  final String title;
  final String summary;
  final String discovery;
  final List<String> keySteps;
}
