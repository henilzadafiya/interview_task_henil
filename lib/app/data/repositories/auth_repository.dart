import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:interview_task_henil/app/core/constants/app_constants.dart';
import 'package:interview_task_henil/app/data/models/user_model.dart';
import 'package:interview_task_henil/app/data/providers/auth_provider.dart';

class AuthRepository {
  final FirebaseAuthProvider _authProvider;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  AuthRepository(this._authProvider);

  User? get currentUser => _authProvider.currentUser;

  Stream<User?> get authStateChanges => _authProvider.authStateChanges;

  Future<UserModel> signInWithEmail(String email, String password) async {
    final credential = await _authProvider.signInWithEmail(email, password);
    return await _getUserProfile(credential.user!.uid);
  }

  Future<UserModel> signUpWithEmail({
    required String name,
    required String email,
    required String password,
  }) async {
    final credential = await _authProvider.signUpWithEmail(email, password);
    final user = credential.user!;

    await user.updateDisplayName(name);

    final userModel = UserModel(
      uid: user.uid,
      email: email,
      displayName: name,
      profileComplete: true,
      createdAt: DateTime.now(),
    );

    await _saveUserProfile(userModel);
    return userModel;
  }

  Future<UserModel?> signInWithGoogle() async {
    final credential = await _authProvider.signInWithGoogle();
    if (credential == null) return null;

    final user = credential.user!;
    final doc = await _firestore
        .collection(AppConstants.usersCollection)
        .doc(user.uid)
        .get();

    if (doc.exists) {
      return UserModel.fromMap(doc.data()!);
    }

    final googleName = user.displayName ?? '';
    final hasName = googleName.trim().isNotEmpty;

    final userModel = UserModel(
      uid: user.uid,
      email: user.email ?? '',
      displayName: googleName,
      profileComplete: hasName,
      createdAt: DateTime.now(),
    );

    await _saveUserProfile(userModel);
    return userModel;
  }

  Future<UserModel> completeProfile({required String name}) async {
    final user = currentUser!;
    final userModel = UserModel(
      uid: user.uid,
      email: user.email ?? '',
      displayName: name,
      profileComplete: true,
      createdAt: DateTime.now(),
    );

    await _saveUserProfile(userModel);
    await user.updateDisplayName(name);
    return userModel;
  }

  Future<UserModel> _getUserProfile(String uid) async {
    final doc = await _firestore
        .collection(AppConstants.usersCollection)
        .doc(uid)
        .get();

    if (doc.exists) {
      return UserModel.fromMap(doc.data()!);
    }

    throw Exception('User profile not found');
  }

  Future<void> _saveUserProfile(UserModel user) async {
    await _firestore
        .collection(AppConstants.usersCollection)
        .doc(user.uid)
        .set(user.toMap(), SetOptions(merge: true));
  }

  Future<bool> isProfileComplete() async {
    final user = currentUser;
    if (user == null) return false;

    final doc = await _firestore
        .collection(AppConstants.usersCollection)
        .doc(user.uid)
        .get();

    if (!doc.exists) return false;
    return doc.data()?['profileComplete'] ?? false;
  }

  Future<void> signOut() async {
    await _authProvider.signOut();
  }
}
