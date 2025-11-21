import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/user_model.dart';
import '../services/storage_service.dart';

class AuthController extends GetxController {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _fire = FirebaseFirestore.instance;

  final Rxn<User> firebaseUser = Rxn<User>();
  final isLoading = false.obs;

  // Bind auth state
  @override
  void onInit() {
    firebaseUser.bindStream(_auth.authStateChanges());
    super.onInit();
  }

  // Sign up with email/password, then create Firestore profile, send verification email
  Future<void> signUp({
    required String email,
    required String username,
    required String password,
  }) async {
    try {
      isLoading.value = true;

      // 1) Create account with Firebase Auth
      final cred = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      final user = cred.user;
      if (user == null) {
        Get.snackbar('Signup Error', 'Failed to create user.');
        return;
      }

      final uid = user.uid;

      // 2) Save user profile in Firestore
      await _fire.collection('users').doc(uid).set({
        'username': username,
        'email': email,
        'totalScore': 0,
        'createdAt': FieldValue.serverTimestamp(),
      });

      // 3) Send email verification
      try {
        await user.sendEmailVerification();
      } catch (e) {
        // If sending email fails, still proceed but inform the user
        Get.snackbar(
          'Notice',
          'Failed to send verification email. Please check your email settings.',
        );
      }

      // 4) Sign out the newly created user so they must verify before re-entering (optional but common)
      // If you prefer to keep them signed in, you can skip this signOut.
      await _auth.signOut();

      // 5) Do NOT save local user now — wait until successful login to store local info.
      Get.snackbar(
        'Success',
        'Account created. Verification email sent. Please verify your email before logging in.',
      );
      // Navigate to login page
      Get.offAllNamed('/login');
    } on FirebaseAuthException catch (e) {
      // Friendly error messages
      String message = e.message ?? 'An error occurred';
      if (e.code == 'email-already-in-use') {
        message = 'Email already in use.';
      } else if (e.code == 'weak-password') {
        message = 'Password is too weak.';
      } else if (e.code == 'invalid-email') {
        message = 'Invalid email address.';
      }
      Get.snackbar('Signup Error', message);
    } catch (e) {
      Get.snackbar('Signup Error', e.toString());
    } finally {
      // Ensure loader always stops
      isLoading.value = false;
    }
  }

  // Login with username OR email
  Future<void> login({
    required String usernameOrEmail,
    required String password,
  }) async {
    try {
      isLoading.value = true;
      String email = usernameOrEmail.trim();

      if (!email.contains('@')) {
        // treat as username -> lookup email in Firestore
        final snap = await _fire
            .collection('users')
            .where('username', isEqualTo: usernameOrEmail)
            .limit(1)
            .get();

        if (snap.docs.isEmpty) {
          Get.snackbar('Login Error', 'No user found with this username');
          return;
        }
        email = (snap.docs.first.data()['email'] as String);
      }

      final userCred = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      final u = userCred.user;

      if (u == null) {
        Get.snackbar('Login Error', 'Failed to sign in.');
        return;
      }

      // Optionally check email verification:
      // If you want to **require** verified emails before allowing login, uncomment below.
      // if (!u.emailVerified) {
      //   await _auth.signOut();
      //   Get.snackbar('Email not verified', 'Please verify your email before logging in.');
      //   return;
      // }

      // Save local minimal info (only after successful login)
      final doc = await _fire.collection('users').doc(u.uid).get();
      await StorageService.saveLocalUser({
        'uid': u.uid,
        'username': doc.data()?['username'] ?? '',
        'email': email,
      });

      Get.offAllNamed('/home');
    } on FirebaseAuthException catch (e) {
      Get.snackbar('Login Error', e.message ?? 'An error occurred');
    } catch (e) {
      Get.snackbar('Login Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> signOut() async {
    await _auth.signOut();
    await StorageService.clearLocalUser();
    Get.offAllNamed('/login');
  }

  // Fetch current user's profile from Firestore
  Future<UserModel?> fetchProfile() async {
    final u = _auth.currentUser;
    if (u == null) return null;
    final doc = await _fire.collection('users').doc(u.uid).get();
    if (!doc.exists) return null;
    final data = doc.data()!;
    return UserModel(
      uid: u.uid,
      username: data['username'] ?? '',
      email: data['email'] ?? '',
      totalScore: (data['totalScore'] ?? 0) as int,
    );
  }
}
