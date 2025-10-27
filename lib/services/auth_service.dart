import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user_model.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  User? get currentUser => _auth.currentUser;
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  // Sign up with email and password
  Future<UserCredential?> signUpWithEmail({
    required String email,
    required String password,
    required String name,
    required String university,
    required String department,
  }) async {
    try {
      print('🔐 Starting email signup for: $email');
      
      UserCredential result = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      print('✅ Firebase Auth successful for: ${result.user?.uid}');

      if (result.user != null) {
        try {
          // Create user document in Firestore
          await _createUserDocument(
            result.user!,
            name: name,
            university: university,
            department: department,
          );
          print('✅ User document created successfully');
        } catch (firestoreError) {
          print('⚠️ Firestore error during signup: $firestoreError');
          // Continue even if Firestore fails - user is still authenticated
        }
      }

      return result;
    } on FirebaseAuthException catch (e) {
      print('❌ Firebase Auth error: ${e.code} - ${e.message}');
      return null;
    } catch (e) {
      print('❌ Sign up error: $e');
      
      // Handle specific plugin errors
      if (e.toString().contains('PigeonUserDetails') || 
          e.toString().contains('type cast') ||
          e.toString().contains('List<Object?>')) {
        print('🔧 Plugin compatibility issue detected during signup');
        print('🔧 Checking if user was created despite the error...');
        
        // Simple check without additional sign-in attempt
        try {
          await Future.delayed(const Duration(milliseconds: 1000));
          final currentUser = _auth.currentUser;
          if (currentUser != null && currentUser.email == email) {
            print('✅ User was created successfully despite plugin error');
            
            // Try to create the user document
            try {
              await _createUserDocument(
                currentUser,
                name: name,
                university: university,
                department: department,
              );
              print('✅ User document created after plugin error recovery');
            } catch (docError) {
              print('⚠️ Could not create user document after recovery: $docError');
            }
            
            // Create a simple success indicator without problematic UserCredential
            print('🎉 Signup completed successfully despite plugin error');
            return _createMockUserCredential(currentUser);
          } else {
            print('❌ User was not created, plugin error was fatal');
          }
        } catch (checkError) {
          print('❌ Error during recovery check: $checkError');
          // Don't attempt further operations that might cause the same error
        }
      }
      
      return null;
    }
  }

  // Sign in with email and password
  Future<UserCredential?> signInWithEmail({
    required String email,
    required String password,
  }) async {
    try {
      UserCredential result = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return result;
    } on FirebaseAuthException catch (e) {
      print('Firebase Auth error: ${e.code} - ${e.message}');
      return null;
    } catch (e) {
      print('Sign in error: $e');
      return null;
    }
  }



  // Create user document in Firestore
  Future<void> _createUserDocument(
    User user, {
    required String name,
    required String university,
    required String department,
  }) async {
    try {
      print('Creating user document for: ${user.uid}');
      
      final userModel = UserModel(
        id: user.uid,
        name: name,
        email: user.email ?? '',
        university: university,
        department: department,
        photoUrl: user.photoURL ?? '',
        createdAt: DateTime.now(),
      );

      print('User model created: ${userModel.toMap()}');

      await _firestore
          .collection('users')
          .doc(user.uid)
          .set(userModel.toMap());
          
      print('User document created successfully');
    } catch (e) {
      print('Error creating user document: $e');
      rethrow;
    }
  }

  // Get current user data
  Future<UserModel?> getCurrentUserData() async {
    if (currentUser == null) {
      print('❌ getCurrentUserData: No current user');
      return null;
    }

    try {
      print('📱 getCurrentUserData: Fetching data for user ${currentUser!.uid}');
      
      final doc = await _firestore
          .collection('users')
          .doc(currentUser!.uid)
          .get();

      if (doc.exists && doc.data() != null) {
        print('✅ getCurrentUserData: User document found');
        return UserModel.fromMap(doc.data()!);
      } else {
        print('⚠️ getCurrentUserData: User document not found, creating new one');
        
        // Create user document if it doesn't exist
        await _createUserDocument(
          currentUser!,
          name: currentUser!.displayName ?? 'User',
          university: 'Other',
          department: 'Other',
        );
        
        // Fetch the newly created document
        final newDoc = await _firestore
            .collection('users')
            .doc(currentUser!.uid)
            .get();
            
        if (newDoc.exists && newDoc.data() != null) {
          print('✅ getCurrentUserData: New user document created and fetched');
          return UserModel.fromMap(newDoc.data()!);
        }
      }
    } catch (e) {
      print('❌ Get user data error: $e');
      
      // If Firestore fails, create a basic user model from Firebase Auth data
      if (currentUser != null) {
        print('⚠️ Creating fallback user model from Firebase Auth data');
        return UserModel(
          id: currentUser!.uid,
          name: currentUser!.displayName ?? 'User',
          email: currentUser!.email ?? '',
          university: 'Other',
          department: 'Other',
          photoUrl: currentUser!.photoURL ?? '',
          createdAt: DateTime.now(),
        );
      }
    }
    return null;
  }

  // Update user profile
  Future<bool> updateUserProfile(UserModel user) async {
    try {
      await _firestore
          .collection('users')
          .doc(user.id)
          .update(user.toMap());
      return true;
    } catch (e) {
      print('Update profile error: $e');
      return false;
    }
  }

  // Helper method to create a mock UserCredential for successful signups
  UserCredential? _createMockUserCredential(User user) {
    try {
      // Create a simple wrapper that indicates success
      return _MockUserCredential(user);
    } catch (e) {
      print('Error creating mock credential: $e');
      return null;
    }
  }

  // Sign out
  Future<void> signOut() async {
    try {
      print('🔐 Starting sign out process...');
      await _auth.signOut();
      print('✅ Sign out successful');
    } catch (e) {
      print('❌ Sign out error: $e');
      rethrow; // Re-throw to let the UI handle the error
    }
  }
}

// Simple mock class to represent successful signup
class _MockUserCredential implements UserCredential {
  final User _user;
  
  _MockUserCredential(this._user);
  
  @override
  User? get user => _user;
  
  @override
  AdditionalUserInfo? get additionalUserInfo => null;
  
  @override
  AuthCredential? get credential => null;
}