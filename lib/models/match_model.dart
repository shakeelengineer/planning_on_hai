class MatchModel {
  final String id;
  final String planId;
  final String planTitle;
  final List<String> users;
  final List<String> userNames;
  final DateTime createdAt;
  final String lastMessage;
  final DateTime lastMessageTime;

  MatchModel({
    required this.id,
    required this.planId,
    required this.planTitle,
    required this.users,
    required this.userNames,
    required this.createdAt,
    this.lastMessage = '',
    DateTime? lastMessageTime,
  }) : lastMessageTime = lastMessageTime ?? createdAt;

  factory MatchModel.fromMap(Map<String, dynamic> map) {
    return MatchModel(
      id: map['id'] ?? '',
      planId: map['planId'] ?? '',
      planTitle: map['planTitle'] ?? '',
      users: List<String>.from(map['users'] ?? []),
      userNames: List<String>.from(map['userNames'] ?? []),
      createdAt: DateTime.fromMillisecondsSinceEpoch(map['createdAt'] ?? 0),
      lastMessage: map['lastMessage'] ?? '',
      lastMessageTime: DateTime.fromMillisecondsSinceEpoch(
        map['lastMessageTime'] ?? map['createdAt'] ?? 0,
      ),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'planId': planId,
      'planTitle': planTitle,
      'users': users,
      'userNames': userNames,
      'createdAt': createdAt.millisecondsSinceEpoch,
      'lastMessage': lastMessage,
      'lastMessageTime': lastMessageTime.millisecondsSinceEpoch,
    };
  }
}