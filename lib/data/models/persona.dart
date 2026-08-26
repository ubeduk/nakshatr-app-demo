enum Persona { student, alumni, employer }

class PersonaOption {
  const PersonaOption({
    required this.persona,
    required this.title,
    required this.tagline,
  });

  final Persona persona;
  final String title;
  final String tagline;
}
