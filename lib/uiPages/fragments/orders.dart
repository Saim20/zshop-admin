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
    Query orders = FirebaseFirestore.instance
        .collection('orders')
        .where('status', isNotEqualTo: 'complete');

    return StreamBuilder<QuerySnapshot>(
      stream: orders.snapshots(),
      builder: (BuildContext context, AsyncSnapshot<QuerySnapshot> snapshot) {
        if (snapshot.hasError) {
          print(snapshot.error);
          return Text('Something went wrong');
        }
        if (snapshot.connectionState == ConnectionState.active) {
          if (snapshot.hasData) {
            if (snapshot.data.docs.isNotEmpty) {
              return Scaffold(
                appBar: AppBar(
                  title: Padding(
                    padding: const EdgeInsets.fromLTRB(40.0, 5.0, 20.0, 10.0),
                    child: Text(
                      'Orders',
                      style: TextStyle(
                          fontSize: 22.0,
                          fontWeight: FontWeight.w400,
                          color: Colors.black),
                    ),
                  ),
                  elevation: 0.0,
                  backgroundColor: Colors.grey[100],
                ),
                backgroundColor: Colors.grey[100],
                body: ListView(
                  children: snapshot.data.docs.map((DocumentSnapshot order) {
                    return InkWell(
                      onTap: () {
                        Navigator.of(context).pushNamed('/orderpage',
                            arguments: {'order': order});
                      },
                      child: Card(
                        child: Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(10.0),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    order.data()['name'],
                                    style: TextStyle(fontSize: 18.0),
                                  ),
                                  if (order.data()['status'] == 'confirmed')
                                    Text(
                                      ' - Confirmed',
                                      style: TextStyle(
                                          fontSize: 18.0,
                                          color: Colors.redAccent),
                                    ),
                                  if (order.data()['status'] == 'shipped')
                                    Text(
                                      ' - Shipped',
                                      style: TextStyle(
                                          fontSize: 18.0,
                                          color: Colors.blueAccent),
                                    ),
                                ],
                              ),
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
                ),
              );
            } else {
              return Container(
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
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
        }
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                height: 100.0,
                child: SpinKitSquareCircle(
                  color: Colors.blueAccent,
                  size: 50.0,
                ),
              ),
              Text(
                'Loading',
                style: TextStyle(fontSize: 25.0, color: Colors.blueAccent),
              ),
            ],
          ),
        );
      },
    );
  }
}
