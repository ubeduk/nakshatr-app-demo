class Batch {
  const Batch({
    required this.id,
    required this.name,
    required this.location,
    required this.learnerCount,
    required this.teamCount,
    required this.courseDates,
    this.graduated = false,
    this.standoutNote,
  });

  final String id;
  final String name;
  final String location;
  final int learnerCount;
  final int teamCount;
  final String courseDates;
  final bool graduated;
  final String? standoutNote;
}
