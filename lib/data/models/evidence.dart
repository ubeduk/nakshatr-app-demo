enum EvidenceType { photo, video, measurement, note, verification }

class Evidence {
  const Evidence({
    required this.id,
    required this.missionId,
    required this.type,
    required this.caption,
  });

  final String id;
  final String missionId;
  final EvidenceType type;
  final String caption;
}
