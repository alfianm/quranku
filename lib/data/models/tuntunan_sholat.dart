class TuntunanSholat {
  final String id;
  final String name;
  final String description;
  final List<SholatStep> steps;

  TuntunanSholat({
    required this.id,
    required this.name,
    required this.description,
    required this.steps,
  });
}

class SholatStep {
  final String title;
  final String arabic;
  final String latin;
  final String translation;
  final String? image;

  SholatStep({
    required this.title,
    required this.arabic,
    required this.latin,
    required this.translation,
    this.image,
  });
}
