import 'package:firebase_auth/firebase_auth.dart';
//import 'package:firebase_core/firebase_core.dart';
//import 'package:flutter/material.dart';
//import 'firebase_options.dart';
//import 'package:flutter_riverpod/flutter_riverpod.dart';

class Auth{
  Auth();
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

  User? get currentUser => _firebaseAuth.currentUser;

  bool isSignedIn(){
    if(_firebaseAuth.currentUser == null){
      return false;
    }
    else{
      return true;
    }
  }

  Stream<User?> get authStateChanges => _firebaseAuth.authStateChanges();

  Future<void> createUserWithEmailAndPassword({required String email,required String password})async{
    await  _firebaseAuth.createUserWithEmailAndPassword(email: email, password: password);
  }

  Future<void> signInWithEmailAndPassword({required String email,required String password})async{
    await  _firebaseAuth.signInWithEmailAndPassword(email: email, password: password);
  }

  Future<void> signOut()async{
    await _firebaseAuth.signOut();
  }
}