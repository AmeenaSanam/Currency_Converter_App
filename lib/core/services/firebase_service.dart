import 'package:firebase_auth/firebase_auth.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class FirebaseService {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

  Future<User?> signUp(String email, String password) async {
    try {
      final credential = await _firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      return credential.user;
    } on FirebaseAuthException catch (e) {
      switch (e.code) {
        case 'email-already-in-use':
          throw ('Oops! This email is already registered.');
        case 'operation-not-allowed':
          throw ('Sign up is currently disabled. Try again later.');
        default:
          throw ('Sign up failed. Please try again.');
      }
    } catch (_) {
      throw ('Something went wrong. Try again.');
    }
  }

  Future<User?> signIn(String email, String password) async {
    try {
      final credential = await _firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return credential.user;
    } on FirebaseAuthException catch (e) {
      switch (e.code) {
        case 'user-not-found':
          throw ('No account found with this email.');
        case 'wrong-password':
          throw ('The password you entered is incorrect.');
        case 'invalid-email':
          throw ('Please enter a valid email address.');
        case 'too-many-requests':
          throw ('Too many attempts. Please try again later.');
        default:
          throw ('Login failed: please try again.');
      }
    } catch (_) {
      throw ('Something went wrong. Try again.');
    }
  }

  Future<void> signOut() async {
    await _firebaseAuth.signOut();
  }

  User? get currentUser => _firebaseAuth.currentUser;
}
