import 'package:flutter/material.dart';
import 'package:zshop_admin/uiPages/fragments/menu.dart';
import 'package:zshop_admin/uiPages/fragments/orders.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedItem = 0;
  Color appbarColor = Colors.transparent;
  Color appbarTextColor = Colors.blue;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(70.0),
        child: AppBar(
          iconTheme: IconThemeData(color: appbarTextColor),
          elevation: 0.0,
          backgroundColor: appbarColor,
          title: Container(
            margin: const EdgeInsets.fromLTRB(30.0, 50.0, 30.0, 30.0),
            child: Text(
              'Zshop Admin',
              style: TextStyle(
                  color: appbarTextColor,
                  fontWeight: FontWeight.w300,
                  fontSize: 30.0),
            ),
          ),
            actions: [
              Padding(
                padding: const EdgeInsets.fromLTRB(0.0, 15.0, 20.0, 0.0),
                child: IconButton(
                    icon: Hero(
                      tag: 'accountHero',
                      child: Icon(
                        Icons.account_circle,
                        color: Colors.blue,
                        size: 30.0,
                      ),
                    ),
                    onPressed: () {
                      Navigator.of(context).pushNamed('/account');
                    }),
              )
            ],
        ),
      ),
      backgroundColor: Colors.grey[100],
      body: selectedItem == 0 ? OrdersFragment() : MenuFragment(),
      bottomNavigationBar: BottomNavigationBar(
          items: [
            BottomNavigationBarItem(
                icon: Icon(Icons.list),
                label: 'Orders',
                backgroundColor: Colors.blue[500]),
            BottomNavigationBarItem(
                icon: Icon(Icons.menu),
                label: 'Menu',
                backgroundColor: Colors.deepPurple[600]),
          ],
          unselectedItemColor: Colors.white54,
          currentIndex: selectedItem,
          selectedItemColor: Colors.white,
          showUnselectedLabels: false,
          type: BottomNavigationBarType.shifting,
          onTap: (index) {
            setState(() {
              selectedItem = index;
            });
          }),
    );
  }
}
