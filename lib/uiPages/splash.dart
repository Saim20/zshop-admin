import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class SplashPage extends StatelessWidget {
  void goHome(context) async {
    if (FirebaseAuth.instance.currentUser != null) {
      await Future.delayed(Duration(seconds: 1)).then((value) => Navigator.of(context).pushReplacementNamed('/home'));
    } else {
      await Future.delayed(Duration(seconds: 1)).then((value) => Navigator.of(context).pushReplacementNamed('/signin'));
    }
  }

  @override
  Widget build(BuildContext context) {
    goHome(context);

    return Scaffold(
        body: SafeArea(
      child: Center(
        child: Image.asset(
          'assets/images/zshop_logo.png',
          height: 100.0,
        ),
      ),
    ));
  }
}
