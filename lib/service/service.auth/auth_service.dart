import 'package:firebase_auth/firebase_auth.dart';

class AuthService{
  //singleton
  AuthService._();
  //take instance of firebase in my project
  static final AuthService instance =AuthService._();

  final FirebaseAuth _auth = FirebaseAuth.instance;

  //async mean this function work in parallel with other functions
  Future<User?> signup({required String email, required String password}) async{
    try{
      final res = await _auth.createUserWithEmailAndPassword(email: email, password: password);
      return res.user;
    }
    on FirebaseAuthException catch(e){
      throw Exception(e);
    }
  }

  Future<User?> login ({required String email, required String password}) async{
    try{
      final res = await _auth.signInWithEmailAndPassword(email: email, password: password);
      return res.user;
    }
    on FirebaseAuthException catch(e){
      throw Exception(e);
    }
  }


  Future<void> logout() async{
     await _auth.signOut();

  }


}