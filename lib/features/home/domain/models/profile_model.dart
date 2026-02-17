class DiscoveryProfile {
  final String id;
  final String name;
  final int age;
  final String job;
  final String distance;
  final double distanceKm; // Numeric distance for filtering
  final String city;
  final bool isVerified;
  final String imageUrl; // Primary image
  final List<String> images; // Gallery
  final String bio;
  final List<String> interests;
  final Map<String, String> stats;
  final String lookingFor;
  final List<String> desires; // What the person desires/looking for tags

  DiscoveryProfile({
    required this.id,
    required this.name,
    required this.age,
    required this.job,
    required this.distance,
    required this.distanceKm,
    required this.city,
    required this.isVerified,
    required this.imageUrl,
    required this.images,
    required this.bio,
    required this.interests,
    required this.stats,
    required this.lookingFor,
    required this.desires,
  });
}
