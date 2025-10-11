import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:flutter/foundation.dart';

/// Google Sign-In Service Class for latest version 7.x
class GoogleSignInService {
  static final FirebaseAuth _auth = FirebaseAuth.instance;
  static final GoogleSignIn _googleSignIn = GoogleSignIn.instance;
  static bool isInitialized = false;

  /// Initialize Google Sign-In with server client ID
  static Future<void> initSignIn() async {
    if (!isInitialized) {
      await _googleSignIn.initialize(
        serverClientId: '289333664073-etd9mequ6l64gr3t5sa4mbfuka13p904.apps.googleusercontent.com',
      );
      isInitialized = true;
    }
  }

  /// Sign in with Google
  static Future<UserCredential?> signInWithGoogle() async {
    try {
      /// Initialize first
      await initSignIn();

      /// Start authentication flow
      final GoogleSignInAccount? googleUser = await _googleSignIn.authenticate();

      if (googleUser == null) {
        debugPrint('Google Sign-In cancelled by user');
        return null;
      }

      /// Get authentication details
      final idToken = googleUser.authentication.idToken;
      final authorizationClient = googleUser.authorizationClient;

      /// Get authorization for required scopes
      GoogleSignInClientAuthorization? authorization =
      await authorizationClient.authorizationForScopes(['email', 'profile']);

      String? accessToken = authorization?.accessToken;

      /// If access token is null, try again
      if (accessToken == null) {
        final authorization2 = await authorizationClient.authorizationForScopes(
          ['email', 'profile'],
        );

        if (authorization2?.accessToken == null) {
          throw FirebaseAuthException(
              code: "access_token_error",
              message: "Failed to get access token"
          );
        }
        authorization = authorization2;
        accessToken = authorization!.accessToken;
      }

      /// Create Firebase credential
      final credential = GoogleAuthProvider.credential(
        accessToken: accessToken,
        idToken: idToken,
      );

      /// Sign in to Firebase
      final UserCredential userCredential =
      await _auth.signInWithCredential(credential);

      final User? user = userCredential.user;

      /// Save user data to Firestore
      if (user != null) {
        await _saveUserToFirestore(user);
      }

      return userCredential;
    } on FirebaseAuthException catch (e) {
      debugPrint('Firebase Auth Error: ${e.code} - ${e.message}');
      rethrow;
    } catch (e) {
      debugPrint('Google Sign-In Error: $e');
      rethrow;
    }
  }

  /// Save user data to Firestore
  static Future<void> _saveUserToFirestore(User user) async {
    try {
      final userDoc = FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid);

      final docSnapshot = await userDoc.get();

      if (!docSnapshot.exists) {
        await userDoc.set({
          'uid': user.uid,
          'name': user.displayName ?? '',
          'email': user.email ?? '',
          'photoURL': user.photoURL ?? '',
          'provider': 'google',
          'createdAt': FieldValue.serverTimestamp(),
          'lastSignIn': FieldValue.serverTimestamp(),
        });
        debugPrint('New user created in Firestore');
      } else {
        /// Update last sign in time
        await userDoc.update({
          'lastSignIn': FieldValue.serverTimestamp(),
        });
        debugPrint('User sign-in time updated');
      }
    } catch (e) {
      debugPrint('Error saving user to Firestore: $e');
    }
  }

  /// Sign out
  static Future<void> signOut() async {
    try {
      await _googleSignIn.signOut();
      await _auth.signOut();
      debugPrint('User signed out successfully');
    } catch (e) {
      debugPrint('Error signing out: $e');
      rethrow;
    }
  }

  /// Get current user
  static User? getCurrentUser() {
    return _auth.currentUser;
  }

  /// Check if user is signed in
  static bool get isSignedIn => _auth.currentUser != null;

  /// Stream of auth state changes
  static Stream<User?> get authStateChanges => _auth.authStateChanges();
}