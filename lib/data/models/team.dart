class TeamMember {
  const TeamMember({
    required this.id,
    required this.name,
    required this.role,
    required this.initials,
  });

  final String id;
  final String name;
  final String role;
  final String initials;
}

class Team {
  const Team({
    required this.id,
    required this.name,
    required this.batchId,
    required this.members,
    required this.missionsVerified,
    required this.totalMissions,
    this.strengths = const [],
    this.workHighlights = const [],
  });

  final String id;
  final String name;
  final String batchId;
  final List<TeamMember> members;
  final int missionsVerified;
  final int totalMissions;
  final List<String> strengths;

  /// Short, non-interactive blurbs of what this team has produced — used on
  /// team pages that don't have full Mission/Evidence records the way Team
  /// Vega does.
  final List<String> workHighlights;
}
