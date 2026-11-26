class ProfileModel {
  String name;
  int streak;
  int friendsCount;
  String? avatarUrl;

  ProfileModel({
    required this.name,
    this.streak = 0,
    this.friendsCount = 0,
    this.avatarUrl,
  });

  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    return ProfileModel(
      name: (json['username'] as String?) ?? '',
      streak: (json['streak'] as int?) ?? 0,
      friendsCount: (json['friendsCount'] as int?) ?? 0,
      avatarUrl: json['avatarUrl'] as String?,
    );
  }

  ProfileModel copyWith({
    String? name,
    int? streak,
    int? friendsCount,
    String? avatarUrl,
  }) {
    return ProfileModel(
      name: name ?? this.name,
      streak: streak ?? this.streak,
      friendsCount: friendsCount ?? this.friendsCount,
      avatarUrl: avatarUrl ?? this.avatarUrl,
    );
  }
}
