import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/plan_model.dart';
import '../models/user_model.dart';
import '../models/match_model.dart';

class PlanService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Create a new plan
  Future<bool> createPlan({
    required String title,
    required String category,
    String location = '',
    String description = '',
  }) async {
    try {
      final user = _auth.currentUser;
      if (user == null) return false;

      // Get user data
      final userDoc = await _firestore.collection('users').doc(user.uid).get();
      final userData = UserModel.fromMap(userDoc.data()!);

      final planId = _firestore.collection('plans').doc().id;
      final plan = PlanModel(
        id: planId,
        title: title,
        category: category,
        creatorId: user.uid,
        creatorName: userData.name,
        creatorPhotoUrl: userData.photoUrl,
        location: location,
        description: description,
        createdAt: DateTime.now(),
      );

      await _firestore.collection('plans').doc(planId).set(plan.toMap());
      return true;
    } catch (e) {
      print('Create plan error: $e');
      return false;
    }
  }

  // Get plans for swipe feed (excluding user's own plans and already liked)
  Stream<List<PlanModel>> getSwipePlans() {
    final user = _auth.currentUser;
    if (user == null) return Stream.value([]);

    return _firestore
        .collection('plans')
        .where('isActive', isEqualTo: true)
        .orderBy('createdAt', descending: true)
        .limit(50)
        .snapshots()
        .map((snapshot) {
      // Filter out user's own plans on the client side to avoid Firestore index issues
      return snapshot.docs
          .map((doc) => PlanModel.fromMap(doc.data()))
          .where((plan) => plan.creatorId != user.uid)
          .take(20)
          .toList();
    });
  }

  // Like a plan (swipe right)
  Future<bool> likePlan(String planId) async {
    try {
      final user = _auth.currentUser;
      if (user == null) return false;

      // Add user to plan's interested users
      await _firestore.collection('plans').doc(planId).update({
        'interestedUsers': FieldValue.arrayUnion([user.uid]),
      });

      // Add plan to user's liked plans
      await _firestore.collection('users').doc(user.uid).update({
        'likedPlans': FieldValue.arrayUnion([planId]),
      });

      // Check if it's a match (plan creator also liked this user's interest)
      await _checkForMatch(planId);

      return true;
    } catch (e) {
      print('Like plan error: $e');
      return false;
    }
  }

  // Check for match and create match document
  Future<void> _checkForMatch(String planId) async {
    try {
      final user = _auth.currentUser;
      if (user == null) return;

      final planDoc = await _firestore.collection('plans').doc(planId).get();
      final plan = PlanModel.fromMap(planDoc.data()!);

      // If there are multiple interested users, create a match
      if (plan.interestedUsers.length >= 2) {
        final matchId = _firestore.collection('matches').doc().id;
        
        // Get user names
        final userNames = <String>[];
        for (String userId in plan.interestedUsers) {
          final userDoc = await _firestore.collection('users').doc(userId).get();
          final userData = UserModel.fromMap(userDoc.data()!);
          userNames.add(userData.name);
        }

        final match = MatchModel(
          id: matchId,
          planId: planId,
          planTitle: plan.title,
          users: plan.interestedUsers,
          userNames: userNames,
          createdAt: DateTime.now(),
        );

        await _firestore.collection('matches').doc(matchId).set(match.toMap());

        // Add match to all users' joined plans
        for (String userId in plan.interestedUsers) {
          await _firestore.collection('users').doc(userId).update({
            'joinedPlans': FieldValue.arrayUnion([planId]),
          });
        }
      }
    } catch (e) {
      print('Check match error: $e');
    }
  }

  // Get user's matches
  Stream<List<MatchModel>> getUserMatches() {
    final user = _auth.currentUser;
    if (user == null) return Stream.value([]);

    return _firestore
        .collection('matches')
        .where('users', arrayContains: user.uid)
        .snapshots()
        .map((snapshot) {
      List<MatchModel> matches = snapshot.docs
          .map((doc) => MatchModel.fromMap(doc.data()))
          .toList();
      
      // Sort by lastMessageTime on client side
      matches.sort((a, b) => b.lastMessageTime.compareTo(a.lastMessageTime));
      return matches;
    });
  }

  // Search plans by category or keyword
  Stream<List<PlanModel>> searchPlans({
    String? category,
    String? keyword,
  }) {
    Query query = _firestore
        .collection('plans')
        .where('isActive', isEqualTo: true);

    if (category != null && category.isNotEmpty) {
      query = query.where('category', isEqualTo: category);
    }

    return query
        .limit(50)
        .snapshots()
        .map((snapshot) {
      List<PlanModel> plans = snapshot.docs
          .map((doc) => PlanModel.fromMap(doc.data() as Map<String, dynamic>))
          .toList();

      // Filter by keyword if provided
      if (keyword != null && keyword.isNotEmpty) {
        plans = plans.where((plan) =>
            plan.title.toLowerCase().contains(keyword.toLowerCase()) ||
            plan.description.toLowerCase().contains(keyword.toLowerCase())
        ).toList();
      }

      // Sort by createdAt on client side
      plans.sort((a, b) => b.createdAt.compareTo(a.createdAt));
      return plans;
    });
  }

  // Get user's created plans
  Stream<List<PlanModel>> getUserPlans() {
    final user = _auth.currentUser;
    if (user == null) return Stream.value([]);

    return _firestore
        .collection('plans')
        .where('creatorId', isEqualTo: user.uid)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) => PlanModel.fromMap(doc.data()))
          .toList();
    });
  }
}