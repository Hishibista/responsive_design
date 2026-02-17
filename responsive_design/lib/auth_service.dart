import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  //we keep the instance private so only this class handles Auth
  //singleton
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Sign In Method 
  Future<User?> signIn({
    required String email, 
    required String password,
  }) async{
    try{
      final UserCredential credential = await _auth.signInWithEmailAndPassword(
        email: email, 
        password: password,
      );
      return credential.user;
    } on FirebaseAuthException catch (e){
      //Handle specific Firebase errors (Upper Level requirement)
      if (e.code == 'user-not-found'){
        throw Exception('No user found for that email,');
      } else if(e.code == 'wrong pass'){
        throw Exception('wrong pass provided');
      }else{
        throw Exception(e.message ?? 'An error occured');
      }
    } catch (e){
      throw Exception('system error: $e');
    }
  }
  //sign out method
  Future<void> signOut() async{
    await _auth.signOut();
  }

}