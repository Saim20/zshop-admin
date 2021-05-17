import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

class OrdersFragment extends StatefulWidget {
  @override
  _OrdersFragmentState createState() => _OrdersFragmentState();
}

class _OrdersFragmentState extends State<OrdersFragment> {

  @override
  Widget build(BuildContext context) {

    CollectionReference orders =
    FirebaseFirestore.instance.collection('orders');

    return StreamBuilder<QuerySnapshot>(
      stream: orders.snapshots(),
      builder: (BuildContext context, AsyncSnapshot<QuerySnapshot> snapshot) {
        if (snapshot.hasError) {
          print(snapshot.error);
          return Text('Something went wrong');
        }
        if (snapshot.connectionState == ConnectionState.done) {
          print('HEREEEEEEEEEEEE');
          if (snapshot.hasData) {
            return ListView(
              children: snapshot.data.docs.map((DocumentSnapshot order) {
                return InkWell(
                  onTap: () {
                    Navigator.of(context)
                        .pushNamed('/orderpage', arguments: {'order': order});
                  },
                  child: Card(
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(10.0),
                          child: Text(order.data()['name']),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(10.0),
                          child: Text(order.data()['phone']),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            );
          }
          if (snapshot.hasData) {
            return Container(
              child: Center(
                child: Column(
                  children: [
                    Icon(
                      Icons.remove_shopping_cart_outlined,
                      size: 40.0,
                      color: Colors.blue,
                    ),
                    Text(
                      'No Orders',
                      style: TextStyle(
                        fontSize: 25.0,
                        color: Colors.blue,
                        fontWeight: FontWeight.bold,
                      ),
                    )
                  ],
                ),
              ),
            );
          }
        }
        return Container();
      },
    );
  }
}
