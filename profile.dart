class Profile {
  Profile({
    required this.id,
    required this.tiers,
    required this.skills,
    required this.regions,
    required this.score,
  });
  final String id, tiers;
  final List<String> skills, regions;
  final num score;
  Map<String, dynamic> toMap() => {
    'tiers': tiers,
    'skills': skills,
    'regions': regions,
    'score': score,
  };
}
