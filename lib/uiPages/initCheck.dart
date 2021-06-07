import 'package:flutter/material.dart';

class InitCheckPage extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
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
