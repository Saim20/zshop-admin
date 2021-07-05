import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:zshop_admin/uiElements/orderProductCard.dart';

class OrderPage extends StatefulWidget {
  @override
  State<OrderPage> createState() => _OrderPageState();
}

class _OrderPageState extends State<OrderPage> {
  String? localStatus;

  @override
  Widget build(BuildContext context) {
    BuildContext thisContext = context;

    var order;
    var data =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
    order = data['order'];

    if (localStatus == null) localStatus = order.data()!['status'];

    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.blue),
        elevation: 0.0,
        backgroundColor: Colors.transparent,
        title: Container(
          margin: const EdgeInsets.fromLTRB(30.0, 30.0, 30.0, 30.0),
          child: Text(
            'Order page',
            style: TextStyle(
                color: Colors.blue,
                fontWeight: FontWeight.w300,
                fontSize: 30.0),
          ),
        ),
      ),
      body: FutureBuilder<QuerySnapshot>(
        future: order.reference.collection('products').get(),
        builder:
            ((BuildContext context, AsyncSnapshot<QuerySnapshot> snapshot) {
          if (snapshot.hasError) {
            return Center(
              child: Text('Error'),
            );
          }
          if (snapshot.connectionState == ConnectionState.done) {
            return ListView(
              children: [
                Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'User name: ${order.data()!['name']}',
                            style: TextStyle(
                              fontSize: 18.0,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          if (localStatus == 'confirmed')
                            Text(
                              ' - Confirmed',
                              style: TextStyle(
                                  fontSize: 18.0, color: Colors.redAccent),
                            ),
                          if (localStatus == 'shipped')
                            Text(
                              ' - Shipped',
                              style: TextStyle(
                                  fontSize: 18.0, color: Colors.blueAccent),
                            ),
                          if (localStatus == 'canceled')
                            Text(
                              ' - Canceled',
                              style: TextStyle(
                                  fontSize: 18.0, color: Colors.purple),
                            ),
                          if (localStatus == 'complete')
                            Text(
                              ' - Complete',
                              style: TextStyle(
                                  fontSize: 18.0, color: Colors.green),
                            ),
                        ],
                      ),
                      Text(
                        'Phone number: ${order.data()!['phone']}',
                        style: TextStyle(
                          fontSize: 18.0,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      // Shows the e-mail address of user
                      Text(
                        'E-mail: ${order.data()!['email']}',
                        style: TextStyle(
                          fontSize: 18.0,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'Address: ${order.data()!['address']}',
                        style: TextStyle(
                          fontSize: 18.0,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'Payment Method: ${order.data()!['paymentMethod']}',
                        style: TextStyle(
                          fontSize: 18.0,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'Payment status: ${order.data()!['paymentStatus']}',
                        style: TextStyle(
                          fontSize: 18.0,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'Transaction ID: ${order.data()!['transactionId']}',
                        style: TextStyle(
                          fontSize: 18.0,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'Payment Time: ${order.data()!['paymentTime']}',
                        style: TextStyle(
                          fontSize: 18.0,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Padding(
                        padding:
                            const EdgeInsets.fromLTRB(10.0, 20.0, 10.0, 0.0),
                        child: Text(
                          'Products:',
                          style: TextStyle(
                            fontSize: 20.0,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Column(
                  children: snapshot.data!.docs
                      .map((e) => OrderProductCard(
                            e: e,
                          ))
                      .toList(),
                ),
                Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      if (localStatus == 'placed')
                        ElevatedButton(
                            onPressed: () async {
                              showDialog(
                                context: context,
                                builder: (context) => AlertDialog(
                                  title: Text('Confirm order'),
                                  content: Text('Are you sure?'),
                                  actions: [
                                    TextButton(
                                      onPressed: () async {
                                        await order.reference.update({
                                          'status': 'confirmed'
                                        }).then((value) {
                                          Navigator.of(context).pop();
                                        });
                                        for (var doc in snapshot.data!.docs) {
                                          updateStock(doc);
                                        }
                                        setState(() {
                                          localStatus = 'confirmed';
                                        });
                                      },
                                      child: Text('Yes'),
                                    ),
                                    TextButton(
                                      onPressed: () {
                                        Navigator.of(context).pop();
                                      },
                                      child: Text('No'),
                                    ),
                                  ],
                                ),
                                barrierDismissible: true,
                              );
                            },
                            child: Text('Confirm')),
                      if (localStatus == 'confirmed')
                        ElevatedButton(
                            onPressed: () async {
                              showDialog(
                                context: context,
                                builder: (context) => AlertDialog(
                                  title: Text('Ship order'),
                                  content: Text('Are you sure?'),
                                  actions: [
                                    TextButton(
                                      onPressed: () async {
                                        await order.reference
                                            .update({'status': 'shipped'}).then(
                                                (value) {
                                          Navigator.of(context).pop();
                                        });
                                        setState(() {
                                          localStatus = 'shipped';
                                        });
                                      },
                                      child: Text('Yes'),
                                    ),
                                    TextButton(
                                      onPressed: () {
                                        Navigator.of(context).pop();
                                      },
                                      child: Text('No'),
                                    ),
                                  ],
                                ),
                                barrierDismissible: true,
                              );
                            },
                            child: Text('Ship')),
                      if (localStatus == 'shipped')
                        ElevatedButton(
                            onPressed: () async {
                              showDialog(
                                context: context,
                                builder: (context) => AlertDialog(
                                  title: Text('Complete order'),
                                  content: Text('Are you sure?'),
                                  actions: [
                                    TextButton(
                                      onPressed: () async {
                                        order.reference.update({
                                          'status': 'complete'
                                        }).then((value) {
                                          Navigator.of(context).pop();
                                          Navigator.of(thisContext).pop();
                                        });
                                      },
                                      child: Text('Yes'),
                                    ),
                                    TextButton(
                                      onPressed: () {
                                        Navigator.of(context).pop();
                                      },
                                      child: Text('No'),
                                    ),
                                  ],
                                ),
                                barrierDismissible: true,
                              );
                            },
                            child: Text('Complete')),
                      if (! (localStatus == 'complete' ||
                          localStatus == 'canceled'))
                        ElevatedButton(
                          onPressed: () async {
                            showDialog(
                              context: context,
                              builder: (context) => AlertDialog(
                                title: Text('Cancel order'),
                                content: Text('Are you sure?'),
                                actions: [
                                  TextButton(
                                    onPressed: () async {
                                      setState(() {
                                        order.reference.update({
                                          'status': 'canceled'
                                        }).then((value) {
                                          localStatus = 'canceled';
                                          Navigator.of(context).pop();
                                          Navigator.of(thisContext).pop();
                                        });
                                      });
                                      if (localStatus != 'placed') {
                                        for (var doc in snapshot.data!.docs) {
                                          updateStockDelete(doc);
                                        }
                                      }
                                    },
                                    child: Text('Yes'),
                                  ),
                                  TextButton(
                                    onPressed: () {
                                      Navigator.of(context).pop();
                                    },
                                    child: Text('No'),
                                  ),
                                ],
                              ),
                              barrierDismissible: true,
                            );
                          },
                          child: Text('Cancel'),
                          style: ButtonStyle(
                            backgroundColor:
                                MaterialStateProperty.all(Colors.redAccent),
                          ),
                        ),
                    ],
                  ),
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

  void updateStock(doc) async {
    String id = doc.data()['id'];
    int stockPrev = await FirebaseFirestore.instance
        .collection('products')
        .doc(id)
        .get()
        .then((value) => value.data()!['stock']);
    int stockPres = int.parse((stockPrev - doc.data()!['quantity']).toString());
    FirebaseFirestore.instance.collection('products').doc(id).update({
      'stock': stockPres,
    });
  }

  void updateStockDelete(doc) async {
    String id = doc.data()!['id'];
    int stockPrev = await FirebaseFirestore.instance
        .collection('products')
        .doc(id)
        .get()
        .then((value) => value.data()!['stock']);
    int stockPres = int.parse((stockPrev + doc.data()!['quantity']).toString());
    FirebaseFirestore.instance.collection('products').doc(id).update({
      'stock': stockPres,
    });
  }
}
