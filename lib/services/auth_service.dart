import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthService {
    final FirebaseAuth _auth = FirebaseAuth.instance;
    final GoogleSignIn _googleSignIn = GoogleSignIn();

    // Register with email & password
    Future<User?> register(String email, String password) async {
        try {
            UserCredential result = await _auth.createUserWithEmailAndPassword(email: email, password: password);
            return result.user;
        } catch (e) {
            print('Register error: $e');
            rethrow;
        }
    }

    // Login with email & password
    Future<User?> login(String email, String password) async {
        try {
            UserCredential result = await _auth.signInWithEmailAndPassword(email: email, password: password);
            return result.user;
        } catch (e) {
            print('Login error: $e');
            rethrow;
        }
    }

    // Google Sign-In
    Future<User?> signInWithGoogle() async {
        try {
            final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      
            if (googleUser == null) return null; // user canceled

            final GoogleSignInAuthentication googleAuth = await googleUser.authentication;

            final credential = GoogleAuthProvider.credential(
                accessToken: googleAuth.accessToken,
                idToken: googleAuth.idToken,
            );

            UserCredential result = await _auth.signInWithCredential(credential);
            return result.user;
        } catch (e) {
            print("Google Sign-In error: $e");
            rethrow;
        }
    }

    // Logout
    Future<void> logout() async {
        try{
            await _auth.signOut();
            await _googleSignIn.signOut();
        } catch (e) {
            print('Logout error: $e');
        }
    }

    //Current user
    User? get currentUser => _auth.currentUser;

    // Stream of auth state changes
    Stream<User?> get userChanges => _auth.authStateChanges();
}
