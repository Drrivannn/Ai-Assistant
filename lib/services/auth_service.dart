import 'package:firebase_auth/firebase_auth.dart';

import 'package:get/get.dart';
import 'package:ai_assistant_project/widget/app_snackbar.dart';

/// Service class for handling Firebase Authentication operations
class AuthService extends GetxController {
  static AuthService get instance => Get.find<AuthService>();

  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Reactive user state
  final Rx<User?> firebaseUser = Rx<User?>(null);

  // Loading state
  final RxBool isLoading = false.obs;

  @override
  void onReady() {
    super.onReady();
    // Bind to auth state changes
    firebaseUser.bindStream(_auth.authStateChanges());
  }

  /// Get current user
  User? get currentUser => _auth.currentUser;

  /// Check if user is logged in
  bool get isLoggedIn => currentUser != null;

  /// Stream of auth state changes
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  /// Sign in with email and password
  Future<UserCredential?> signIn({
    required String email,
    required String password,
  }) async {
    try {
      isLoading.value = true;
      final credential = await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      return credential;
    } on FirebaseAuthException catch (e) {
      _showError(_getErrorMessage(e.code));
      return null;
    } catch (e) {
      _showError('An unexpected error occurred');
      return null;
    } finally {
      isLoading.value = false;
    }
  }

  /// Create a new user with email and password
  Future<UserCredential?> signUp({
    required String email,
    required String password,
    String? displayName,
  }) async {
    try {
      isLoading.value = true;
      final credential = await _auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );

      // Update display name if provided
      if (displayName != null && displayName.isNotEmpty) {
        await credential.user?.updateDisplayName(displayName);
      }

      return credential;
    } on FirebaseAuthException catch (e) {
      _showError(_getErrorMessage(e.code));
      return null;
    } catch (e) {
      _showError('An unexpected error occurred');
      return null;
    } finally {
      isLoading.value = false;
    }
  }

  /// Sign out the current user
  Future<void> signOut() async {
    try {
      isLoading.value = true;
      await _auth.signOut();
    } catch (e) {
      _showError('Failed to sign out');
    } finally {
      isLoading.value = false;
    }
  }

  /// Send password reset email
  Future<bool> resetPassword(String email) async {
    try {
      isLoading.value = true;
      await _auth.sendPasswordResetEmail(email: email.trim());
      AppSnackbar.success('Password reset email sent. Check your inbox.');
      return true;
    } on FirebaseAuthException catch (e) {
      _showError(_getErrorMessage(e.code));
      return false;
    } catch (e) {
      _showError('Failed to send reset email');
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  /// Update user display name
  Future<bool> updateDisplayName(String name) async {
    try {
      isLoading.value = true;
      await currentUser?.updateDisplayName(name.trim());
      await currentUser?.reload();
      firebaseUser.value = _auth.currentUser;
      AppSnackbar.success('Display name updated successfully!');
      return true;
    } catch (e) {
      _showError('Failed to update display name');
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  /// Update user password (requires re-authentication)
  Future<bool> updatePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    try {
      isLoading.value = true;
      final user = currentUser;
      if (user == null || user.email == null) {
        _showError('No user logged in');
        return false;
      }

      // Re-authenticate user first
      final credential = EmailAuthProvider.credential(
        email: user.email!,
        password: currentPassword,
      );
      await user.reauthenticateWithCredential(credential);

      // Update password
      await user.updatePassword(newPassword);

      return true;
    } on FirebaseAuthException catch (e) {
      _showError(_getErrorMessage(e.code));
      return false;
    } catch (e) {
      _showError('Failed to update password');
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  /// Show error snackbar
  void _showError(String message) {
    AppSnackbar.error(message);
  }

  /// Convert Firebase error codes to user-friendly messages
  String _getErrorMessage(String code) {
    switch (code) {
      case 'user-not-found':
        return 'No user found with this email';
      case 'wrong-password':
        return 'Wrong password provided';
      case 'invalid-email':
        return 'Invalid email address';
      case 'user-disabled':
        return 'This user has been disabled';
      case 'email-already-in-use':
        return 'An account already exists with this email';
      case 'weak-password':
        return 'Password is too weak';
      case 'operation-not-allowed':
        return 'Email/password sign-in is not enabled';
      case 'too-many-requests':
        return 'Too many attempts. Please try again later';
      case 'invalid-credential':
        return 'Invalid email or password';
      default:
        return 'Authentication failed: $code';
    }
  }
}
