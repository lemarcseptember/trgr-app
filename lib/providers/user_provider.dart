import 'package:trgr_app/data_models/app_user.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class UserProvider extends ChangeNotifier {
  AppUser? _user;
  bool _loaded = false;

  AppUser? get user => _user;

  void setUser(AppUser user) {
    _user = user;
    notifyListeners();
  }

  void clearUser() {
    _user = null;
    _loaded = false;
    notifyListeners();
  }

  Future<void> loadUser() async {
    if (_loaded) return;
    _loaded = true;

    final firebaseUser = FirebaseAuth.instance.currentUser;

    if (firebaseUser == null) return;

    final doc = await FirebaseFirestore.instance
        .collection('users')
        .doc(firebaseUser.uid)
        .get();

    if (doc.exists) {
      _user = AppUser.fromMap(firebaseUser.uid, doc.data()!);
      notifyListeners();
    }
  }
}
