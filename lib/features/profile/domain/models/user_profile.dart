class UserProfile {
  final String id;
  final String name;
  final int age;
  final String job;
  final String bio;
  final List<String> images;
  final List<String> interests;
  final List<String> desires;
  final Map<String, String> stats; // Height, Zodiac, etc.

  UserProfile({
    required this.id,
    required this.name,
    required this.age,
    required this.job,
    required this.bio,
    required this.images,
    required this.interests,
    required this.desires,
    required this.stats,
  });

  UserProfile copyWith({
    String? name,
    int? age,
    String? job,
    String? bio,
    List<String>? images,
    List<String>? interests,
    List<String>? desires,
    Map<String, String>? stats,
  }) {
    return UserProfile(
      id: id,
      name: name ?? this.name,
      age: age ?? this.age,
      job: job ?? this.job,
      bio: bio ?? this.bio,
      images: images ?? this.images,
      interests: interests ?? this.interests,
      desires: desires ?? this.desires,
      stats: stats ?? this.stats,
    );
  }
}
