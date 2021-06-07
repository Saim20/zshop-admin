import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

class AccountPage extends StatefulWidget {
  @override
  _AccountPageState createState() => _AccountPageState();
}

class _AccountPageState extends State<AccountPage> {
  FirebaseAuth authInstance = FirebaseAuth.instance;
  User? user;

  void signOut(bool signOut) {
    FirebaseAuth.instance.signOut();
    Navigator.of(context).pushNamedAndRemoveUntil('/', (route) => false);
  }

  @override
  Widget build(BuildContext context) {
    user = FirebaseAuth.instance.currentUser;
    return Account(
      user: user!,
      signOut: signOut,
    );
  }
}

class Account extends StatelessWidget {
  Account({this.user, this.signOut});

  final User? user;
  final ValueChanged<bool>? signOut;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(70.0),
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: AppBar(
            iconTheme: IconThemeData(color: Colors.blue),
            backgroundColor: Colors.transparent,
            elevation: 0.0,
            title: Text(
              'Account',
              style: TextStyle(
                fontSize: 35.0,
                color: Colors.blue,
                fontWeight: FontWeight.w300,
              ),
            ),
          ),
        ),
      ),
      body: ListView(
        children: [
          SizedBox(
            height: 20.0,
          ),
          Center(
            child: SizedBox(
              height: 150.0,
              width: 150.0,
              child: Hero(
                tag: 'accountHero',
                child: CircleAvatar(
                  backgroundImage: AssetImage('assets/images/user.png'),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(30.0, 30.0, 30.0, 10.0),
            child: Text(
              user!.displayName!,
              style: TextStyle(fontSize: 35.0, fontWeight: FontWeight.w300),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(30.0, 0.0, 30.0, 10.0),
            child: Text(
              user!.email!,
              style: TextStyle(fontSize: 20.0, fontWeight: FontWeight.w300, color: Colors.grey),
            ),
          ),
          SizedBox(
            height: 30.0,
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(30.0, 0.0, 30.0, 10.0),
            child: ElevatedButton.icon(
                onPressed: () {
                  signOut!(true);
                },
                icon: Icon(Icons.logout),
                label: Text('Logout')),
          ),
        ],
      ),
    );
  }
}

class LoadingWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SpinKitSquareCircle(
          color: Colors.blueAccent,
          size: 50.0,
        ),
      ),
    );
  }
}
