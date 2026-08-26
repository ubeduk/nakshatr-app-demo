enum UpdateCategory { dgca, industryNews }

class IndustryUpdate {
  const IndustryUpdate({
    required this.id,
    required this.title,
    required this.category,
    required this.dateLabel,
    required this.summary,
    required this.relevance,
    required this.source,
  });

  final String id;
  final String title;
  final UpdateCategory category;
  final String dateLabel;
  final String summary;
  final String relevance;
  final String source;
}
