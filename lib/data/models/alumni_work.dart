enum AlumniSubmissionState { draft, pendingReview }

class Alumnus {
  const Alumnus({
    required this.id,
    required this.name,
    required this.initials,
    required this.batchId,
    required this.headline,
    required this.alumniSince,
    required this.about,
  });

  final String id;
  final String name;
  final String initials;
  final String batchId;
  final String headline;
  final String alumniSince;
  final String about;
}

class AlumniWork {
  const AlumniWork({
    required this.id,
    required this.alumnusId,
    required this.title,
    required this.role,
    required this.dateLabel,
    required this.summary,
    required this.outcome,
    required this.highlights,
    required this.mediaCount,
    required this.tags,
    required this.relatedCompetencyIds,
  });

  final String id;
  final String alumnusId;
  final String title;
  final String role;
  final String dateLabel;
  final String summary;
  final String outcome;
  final List<String> highlights;
  final int mediaCount;
  final List<String> tags;
  final List<String> relatedCompetencyIds;
}
