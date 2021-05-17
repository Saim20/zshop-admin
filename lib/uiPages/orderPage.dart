import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

class OrderPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    DocumentSnapshot order;
    var data =
        ModalRoute.of(context).settings.arguments as Map<String, dynamic>;
    order = data['order'];
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(100.0),
        child: AppBar(
          iconTheme: IconThemeData(color: Colors.blue),
          elevation: 0.0,
          backgroundColor: Colors.transparent,
          title: Container(
            margin: const EdgeInsets.fromLTRB(30.0, 50.0, 30.0, 30.0),
            child: Text(
              'Order page',
              style: TextStyle(
                  color: Colors.blue,
                  fontWeight: FontWeight.w300,
                  fontSize: 30.0),
            ),
          ),
        ),
      ),
      body: FutureBuilder<QuerySnapshot>(
        future: order.reference.collection('products').get(),
        builder: ((BuildContext context, AsyncSnapshot<QuerySnapshot> snapshot){
          if(snapshot.hasError){
            return Center(child: Text('Error'),);
          }
          if(snapshot.connectionState == ConnectionState.done){
            return ListView(
              children: [
                Text(order.data()['name']),
                Text(order.data()['phone']),
                // Shows the e-mail address of user
                Text(order.id),
                Column(
                  children: snapshot.data.docs.map((e) =>
                    Card(
                      child: Column(
                        children: [
                          Text(e.data()['name']),
                          Text(e.data()['price']),
                          Text(e.data()['deliveryCost']),
                          Text(e.data()['deliveryTaken']),
                          Text(e.data()['setupCost']),
                          Text(e.data()['setupTaken']),
                        ],
                      ),
                    )
                  ).toList(),
                )
              ],
            );
          }
          return Center(
            child: Column(
              children: [
                SpinKitSquareCircle(
                  color: Colors.blueAccent,
                  size: 50.0,
                ),
                Text(
                  'Loading',
                  style: TextStyle(fontSize: 25.0, color: Colors.blueAccent),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}
