enum OpportunityType { internship, competition, fieldTest }

extension OpportunityTypeLabel on OpportunityType {
  String get label {
    switch (this) {
      case OpportunityType.internship:
        return 'Internship';
      case OpportunityType.competition:
        return 'Competition';
      case OpportunityType.fieldTest:
        return 'Field Testing';
    }
  }
}

enum InterestState { notInterested, interestSent }

class Opportunity {
  const Opportunity({
    required this.id,
    required this.orgId,
    required this.title,
    required this.type,
    required this.location,
    required this.duration,
    required this.eligibility,
    required this.deadlineLabel,
    required this.about,
    required this.relatedCompetencyIds,
  });

  final String id;
  final String orgId;
  final String title;
  final OpportunityType type;
  final String location;
  final String duration;
  final String eligibility;
  final String deadlineLabel;
  final String about;
  final List<String> relatedCompetencyIds;
}
