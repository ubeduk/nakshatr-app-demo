class Organization {
  const Organization({
    required this.id,
    required this.name,
    required this.sector,
    required this.verified,
  });

  final String id;
  final String name;
  final String sector;
  final bool verified;
}
