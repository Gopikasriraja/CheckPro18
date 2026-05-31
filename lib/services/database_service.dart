import 'package:firebase_auth/firebase_auth.dart';

class DatabaseService {

  static final FirebaseAuth auth =
      FirebaseAuth.instance;

  // REGISTER
  static Future<bool> registerUser(

    String email,

    String password,

  ) async {

    try {

      await auth
          .createUserWithEmailAndPassword(

        email: email,

        password: password,
      );

      return true;

    } catch (e) {

      print(e);

      return false;
    }
  }

  // LOGIN
  static Future<bool> loginUser(

    String email,

    String password,

  ) async {

    try {

      await auth.signInWithEmailAndPassword(

        email: email,

        password: password,
      );

      return true;

    } catch (e) {

      print(e);

      return false;
    }
  }

  // LOGOUT
  static Future<void> logout() async {

    await auth.signOut();
  }
}