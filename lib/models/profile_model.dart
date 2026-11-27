class ProfileModel {
  String name;
  int streak;
  int highestStreak;
  int followersCount;
  int followingCount;
  String? avatarUrl;

  ProfileModel({
    required this.name,
    this.streak = 0,
    this.highestStreak = 0,
    this.followersCount = 0,
    this.followingCount = 0, 
    this.avatarUrl,
  });

  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    return ProfileModel(
      name: (json['username'] as String?) ?? '',
      streak: (json['streak'] as int?) ?? 0,
      highestStreak: (json['highestStreak'] as int?) ?? 0,
      followersCount: (json['followersCount'] as int?) ?? 0,
      followingCount: (json['followingCount'] as int?) ?? 0,
      avatarUrl: json['avatarUrl'] as String?,
    );
  }

  ProfileModel copyWith({
    String? name,
    int? streak,
    int? highestStreak,
    int? followersCount,
    int? followingCount,
    String? avatarUrl,
  }) {
    return ProfileModel(
      name: name ?? this.name,
      streak: streak ?? this.streak,
      highestStreak: highestStreak ?? this.highestStreak,
      followersCount: followersCount ?? this.followersCount,
      followingCount: followingCount ?? this.followingCount,
      avatarUrl: avatarUrl ?? this.avatarUrl,
    );
  }
}
