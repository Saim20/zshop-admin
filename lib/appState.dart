import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:zshop_admin/uiPages/allOrders.dart';
import 'package:zshop_admin/uiPages/edit.dart';
import 'package:zshop_admin/uiPages/searchResult.dart';
import 'package:zshop_admin/uiPages/account.dart';
import 'package:zshop_admin/uiPages/add.dart';
import 'package:zshop_admin/uiPages/home.dart';
import 'package:zshop_admin/uiPages/initCheck.dart';
import 'package:zshop_admin/uiPages/menu.dart';
import 'package:zshop_admin/uiPages/orderPage.dart';
import 'package:zshop_admin/uiPages/search.dart';
import 'package:zshop_admin/uiPages/login.dart';
import 'package:zshop_admin/uiPages/splash.dart';
import 'package:firebase_app_check/firebase_app_check.dart';

class App extends StatefulWidget {
  @override
  _AppState createState() => _AppState();
}

class _AppState extends State<App> {
  bool init = false;
  bool error = false;

  void initializeFlutterFire() async {
    try {
      // Wait for Firebase to initialize and set `_initialized` state to true
      await Firebase.initializeApp();
      if (!kIsWeb) await FirebaseAppCheck.instance.activate();
      setState(() {
        init = true;
      });
    } catch (e) {
      // Set `_error` state to true if Firebase initialization fails
      print(e);
      setState(() {
        error = true;
      });
    }
  }

  @override
  void initState() {
    initializeFlutterFire();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Zshop',
      routes: {
        '/': (context) => init ? SplashPage() : InitCheckPage(),
        '/home': (context) => HomePage(),
        '/search': (context) => SearchPage(),
        '/searchResult': (context) => SearchResultPage(),
        '/add': (context) => AddPage(),
        '/menu': (context) => MenuPage(),
        '/signin': (context) => LoginPage(),
        '/account': (context) => AccountPage(),
        '/orderpage': (context) => OrderPage(),
        '/allorders': (context) => AllOrdersPage(),
        '/editproduct': (context) => EditPage(),
      },
    );
  }
}
