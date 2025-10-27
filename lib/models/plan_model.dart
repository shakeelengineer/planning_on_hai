class PlanModel {
  final String id;
  final String title;
  final String category;
  final String creatorId;
  final String creatorName;
  final String creatorPhotoUrl;
  final String location;
  final String description;
  final List<String> interestedUsers;
  final DateTime createdAt;
  final bool isActive;

  PlanModel({
    required this.id,
    required this.title,
    required this.category,
    required this.creatorId,
    required this.creatorName,
    this.creatorPhotoUrl = '',
    this.location = '',
    this.description = '',
    this.interestedUsers = const [],
    required this.createdAt,
    this.isActive = true,
  });

  factory PlanModel.fromMap(Map<String, dynamic> map) {
    return PlanModel(
      id: map['id'] ?? '',
      title: map['title'] ?? '',
      category: map['category'] ?? '',
      creatorId: map['creatorId'] ?? '',
      creatorName: map['creatorName'] ?? '',
      creatorPhotoUrl: map['creatorPhotoUrl'] ?? '',
      location: map['location'] ?? '',
      description: map['description'] ?? '',
      interestedUsers: List<String>.from(map['interestedUsers'] ?? []),
      createdAt: DateTime.fromMillisecondsSinceEpoch(map['createdAt'] ?? 0),
      isActive: map['isActive'] ?? true,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'category': category,
      'creatorId': creatorId,
      'creatorName': creatorName,
      'creatorPhotoUrl': creatorPhotoUrl,
      'location': location,
      'description': description,
      'interestedUsers': interestedUsers,
      'createdAt': createdAt.millisecondsSinceEpoch,
      'isActive': isActive,
    };
  }

  String get categoryEmoji {
    switch (category.toLowerCase()) {
      case 'food':
        return '🍽️';
      case 'hangout':
        return '🎉';
      case 'study':
        return '📖';
      case 'chill':
        return '☕';
      case 'sports':
        return '⚽';
      case 'movie':
        return '🎬';
      default:
        return '🎯';
    }
  }
}