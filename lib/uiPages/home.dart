import 'package:flutter/material.dart';
import 'package:zshop_admin/data/data.dart';
import 'package:zshop_admin/uiPages/orders.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(70.0),
        child: AppBar(
          iconTheme: IconThemeData(color: accentColor),
          elevation: 0.0,
          backgroundColor: Colors.transparent,
          title: Container(
            margin: const EdgeInsets.fromLTRB(30.0, 50.0, 30.0, 30.0),
            child: Text(
              '$shopName Admin',
              style: TextStyle(
                  color: accentColor,
                  fontWeight: FontWeight.w300,
                  fontSize: 30.0),
            ),
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.fromLTRB(0.0, 15.0, 0.0, 0.0),
              child: IconButton(
                  icon: Hero(
                    tag: 'menuHero',
                    child: Icon(
                      menuIcon,
                      color: menuColor,
                      size: 30.0,
                    ),
                  ),
                  onPressed: () {
                    Navigator.of(context).pushNamed('/menu');
                  }),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(0.0, 15.0, 0.0, 0.0),
              child: IconButton(
                  tooltip: 'Orders',
                  icon: Hero(
                    tag: 'orderHero',
                    child: Icon(
                      orderIcon,
                      color: orderColor,
                      size: 30.0,
                    ),
                  ),
                  onPressed: () {
                    Navigator.of(context).pushNamed('/allorders');
                  }),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(0.0, 15.0, 20.0, 0.0),
              child: IconButton(
                  icon: Hero(
                    tag: 'accountHero',
                    child: Icon(
                      accountIcon,
                      color: accountColor,
                      size: 30.0,
                    ),
                  ),
                  onPressed: () {
                    Navigator.of(context).pushNamed('/account');
                  }),
            ),
          ],
        ),
      ),
      backgroundColor: Colors.grey[100],
      body: OrdersPage(),
    );
  }
}
