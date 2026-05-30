import 'package:exam_app/feature/repo/auth_repo.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirebaseAuthRepoImpl implements AuthRepo {
  @override
  Future<void> login(String email, String password) {
    final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
      try {
        return _firebaseAuth.signInWithEmailAndPassword(
          email: email,
          password: password,
        );
      }  catch (e) {
        throw Exception(e.toString());
      }
      
   
  }

  @override
  Future<void> register(String email, String password, String name)  {
    final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
    try {
  return _firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
    }  catch (e) {
      throw Exception(e.toString());
    }
   
  }
}
