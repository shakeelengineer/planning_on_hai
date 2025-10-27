class UserModel {
  final String id;
  final String name;
  final String email;
  final String university;
  final String department;
  final String bio;
  final String photoUrl;
  final String currentMood;
  final List<String> likedPlans;
  final List<String> joinedPlans;
  final DateTime createdAt;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.university,
    required this.department,
    this.bio = '',
    this.photoUrl = '',
    this.currentMood = 'Chill 😎',
    this.likedPlans = const [],
    this.joinedPlans = const [],
    required this.createdAt,
  });

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      email: map['email'] ?? '',
      university: map['university'] ?? '',
      department: map['department'] ?? '',
      bio: map['bio'] ?? '',
      photoUrl: map['photoUrl'] ?? '',
      currentMood: map['currentMood'] ?? 'Chill 😎',
      likedPlans: List<String>.from(map['likedPlans'] ?? []),
      joinedPlans: List<String>.from(map['joinedPlans'] ?? []),
      createdAt: DateTime.fromMillisecondsSinceEpoch(map['createdAt'] ?? 0),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'university': university,
      'department': department,
      'bio': bio,
      'photoUrl': photoUrl,
      'currentMood': currentMood,
      'likedPlans': likedPlans,
      'joinedPlans': joinedPlans,
      'createdAt': createdAt.millisecondsSinceEpoch,
    };
  }

  UserModel copyWith({
    String? name,
    String? bio,
    String? photoUrl,
    String? currentMood,
    List<String>? likedPlans,
    List<String>? joinedPlans,
  }) {
    return UserModel(
      id: id,
      name: name ?? this.name,
      email: email,
      university: university,
      department: department,
      bio: bio ?? this.bio,
      photoUrl: photoUrl ?? this.photoUrl,
      currentMood: currentMood ?? this.currentMood,
      likedPlans: likedPlans ?? this.likedPlans,
      joinedPlans: joinedPlans ?? this.joinedPlans,
      createdAt: createdAt,
    );
  }
}