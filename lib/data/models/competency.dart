enum CompetencyLevel { assisted, competent, independent }

extension CompetencyLevelLabel on CompetencyLevel {
  String get label {
    switch (this) {
      case CompetencyLevel.assisted:
        return 'Assisted';
      case CompetencyLevel.competent:
        return 'Competent';
      case CompetencyLevel.independent:
        return 'Independent';
    }
  }
}

class Competency {
  const Competency({
    required this.id,
    required this.name,
    required this.definition,
  });

  final String id;
  final String name;
  final String definition;
}

class StudentCompetency {
  const StudentCompetency({
    required this.competencyId,
    required this.level,
    required this.evidenceMissionIds,
  });

  final String competencyId;
  final CompetencyLevel level;
  final List<String> evidenceMissionIds;
}
