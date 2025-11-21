import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import '../models/user_type.dart';

/// Service class for Firebase Authentication and Firestore operations
/// All Firebase-related operations should go through this service
class FirebaseService {
  // Private constructors to prevent instantiation
  FirebaseService._();

  // Firebase instances
  static final FirebaseAuth _auth = FirebaseAuth.instance;
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Collections
  static const String _usersCollection = 'users';

  // ============================================================================
  // Authentication Getters
  // ============================================================================

  /// Get current authenticated user
  static User? get currentUser => _auth.currentUser;

  /// Get auth state changes stream
  static Stream<User?> get authStateChanges => _auth.authStateChanges();

  /// Check if user is currently logged in
  static bool get isLoggedIn => currentUser != null;

  // ============================================================================
  // Authentication Methods
  // ============================================================================

  /// Sign in with email and password
  /// 
  /// Throws a [String] with Arabic error message on failure
  static Future<UserCredential> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      final userCredential = await _auth.signInWithEmailAndPassword(
        email: email.trim().toLowerCase(),
        password: password,
      );
      return userCredential;
    } on FirebaseAuthException catch (e) {
      throw _handleAuthException(e);
    } catch (e) {
      throw 'حدث خطأ غير متوقع: ${e.toString()}';
    }
  }

  /// Register a new user with email and password
  /// 
  /// Saves user data to Firestore and updates display name
  /// Throws a [String] with Arabic error message on failure
  static Future<UserCredential> registerWithEmailAndPassword({
    required String email,
    required String password,
    required String name,
    required UserType userType,
  }) async {
    try {
      // Create user account
      final userCredential = await _auth.createUserWithEmailAndPassword(
        email: email.trim().toLowerCase(),
        password: password,
      );

      final user = userCredential.user;
      if (user == null) {
        throw 'فشل إنشاء الحساب';
      }

      // Update display name
      await user.updateDisplayName(name);

      // Save user data to Firestore
      await _firestore.collection(_usersCollection).doc(user.uid).set({
        'uid': user.uid,
        'name': name,
        'email': email.trim().toLowerCase(),
        'userType': userType.name,
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      });

      return userCredential;
    } on FirebaseAuthException catch (e) {
      throw _handleAuthException(e);
    } catch (e) {
      throw 'حدث خطأ غير متوقع: ${e.toString()}';
    }
  }

  /// Sign out the current user
  /// 
  /// Throws a [String] with Arabic error message on failure
  static Future<void> signOut() async {
    try {
      await _auth.signOut();
    } catch (e) {
      throw 'فشل تسجيل الخروج: ${e.toString()}';
    }
  }

  /// Send password reset email
  /// 
  /// Throws a [String] with Arabic error message on failure
  static Future<void> resetPassword(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email.trim().toLowerCase());
    } on FirebaseAuthException catch (e) {
      throw _handleAuthException(e);
    } catch (e) {
      throw 'حدث خطأ: ${e.toString()}';
    }
  }

  // ============================================================================
  // Firestore Methods
  // ============================================================================

  /// Get user data from Firestore
  /// 
  /// Returns null if user doesn't exist
  /// Throws a [String] with Arabic error message on failure
  static Future<Map<String, dynamic>?> getUserData(String uid) async {
    try {
      final doc = await _firestore.collection(_usersCollection).doc(uid).get();
      if (doc.exists) {
        return doc.data();
      }
      return null;
    } catch (e) {
      throw 'فشل تحميل بيانات المستخدم: ${e.toString()}';
    }
  }

  /// Update user data in Firestore
  /// 
  /// Throws a [String] with Arabic error message on failure
  static Future<void> updateUserData({
    required String uid,
    required Map<String, dynamic> data,
  }) async {
    try {
      final updateData = {
        ...data,
        'updatedAt': FieldValue.serverTimestamp(),
      };
      await _firestore.collection(_usersCollection).doc(uid).update(updateData);
    } catch (e) {
      throw 'فشل تحديث البيانات: ${e.toString()}';
    }
  }

  // ============================================================================
  // Helper Methods
  // ============================================================================

  /// Get user type from Firestore for current user
  /// 
  /// Returns null if user is not logged in or data not found
  static Future<UserType?> getUserType() async {
    if (currentUser == null) return null;

    try {
      final userData = await getUserData(currentUser!.uid);
      if (userData != null && userData['userType'] != null) {
        return UserType.values.firstWhere(
          (type) => type.name == userData['userType'],
          orElse: () => UserType.patient,
        );
      }
      return null;
    } catch (e) {
      debugPrint('Error getting user type: $e');
      return null;
    }
  }

  /// Handle Firebase Auth exceptions and return Arabic error messages
  static String _handleAuthException(FirebaseAuthException e) {
    switch (e.code) {
      case 'weak-password':
        return 'كلمة المرور ضعيفة جداً';
      case 'email-already-in-use':
        return 'البريد الإلكتروني مستخدم بالفعل';
      case 'user-not-found':
        return 'المستخدم غير موجود';
      case 'wrong-password':
        return 'كلمة المرور خاطئة';
      case 'invalid-email':
        return 'البريد الإلكتروني غير صحيح';
      case 'user-disabled':
        return 'تم تعطيل هذا المستخدم';
      case 'too-many-requests':
        return 'عدد كبير جداً من الطلبات، حاول لاحقاً';
      case 'operation-not-allowed':
        return 'العملية غير مسموحة';
      case 'network-request-failed':
        return 'فشل الاتصال بالشبكة';
      default:
        return 'حدث خطأ: ${e.message ?? e.code}';
    }
  }
}