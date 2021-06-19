import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:zshop_admin/data/data.dart';
import 'package:zshop_admin/services/product.dart';

class ProductCard extends StatefulWidget {
  ProductCard({required this.prod, required this.deleteSuccess});

  final Function deleteSuccess;
  final QueryDocumentSnapshot prod;

  @override
  _ProductCardState createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  @override
  Widget build(BuildContext context) {
    Product product;

    product = Product(
      id: widget.prod.id,
      name: widget.prod.data()['name'],
      description: widget.prod.data()['description'],
      category: widget.prod.data()['category'],
      featured: widget.prod.data()['featured'],
      price: widget.prod.data()['price'],
      offerPrice: widget.prod.data()['offerPrice'],
      stock: widget.prod.data()['stock'],
      deliveryCost: widget.prod.data()['deliveryCost'],
      setupCost: widget.prod.data()['setupCost'],
      imageString: widget.prod.data()['images'],
    );
    product.convert();

    return InkWell(
      onTap: () {
        Navigator.of(context)
            .pushNamed('/editproduct', arguments: {'product': product});
      },
      splashColor: accountColor,
      focusColor: accentColor,
      hoverColor: accentColor,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(8.0, 4.0, 8.0, 4.0),
        child: Card(
          color: Colors.grey[100],
          elevation: 15.0,
          shadowColor: Colors.grey[50],
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.0)),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              productImage(product, context),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(0.0, 15.0, 0.0, 0.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(5.0, 2.0, 5.0, 0.0),
                        child: Text(
                          product.name,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                              fontSize: 15.0, fontWeight: FontWeight.bold),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.fromLTRB(8.0, 0.0, 10.0, 5.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            priceColumn(product),
                            deleteButton(product, context),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Container productImage(Product product, BuildContext context) {
    return Container(
      margin: EdgeInsets.all(10.0),
      child: Hero(
        tag: product.images![0],
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20.0),
          child: product.images!.isEmpty
              ? Image.asset('/assets/images/cart.png')
              : Image.network(
                  product.images![0],
                  height: MediaQuery.of(context).size.width >
                          MediaQuery.of(context).size.height
                      ? 140
                      : 80,
                  width: MediaQuery.of(context).size.width >
                          MediaQuery.of(context).size.height
                      ? 180
                      : 120,
                  fit: BoxFit.cover,
                ),
        ),
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(20.0)),
      ),
    );
  }

  IconButton deleteButton(Product product, BuildContext context) {
    return IconButton(
        onPressed: () async {
          showDialog(
              context: context,
              builder: (context) {
                return AlertDialog(
                    title: Text('Are you sure?'),
                    content: Text('Delete ${product.name}'),
                    actions: [
                      TextButton(
                          onPressed: () async {
                            try {
                              await FirebaseFirestore.instance
                                  .collection('products')
                                  .doc(product.id)
                                  .delete();
                              widget.deleteSuccess();
                              if (product.images!.isNotEmpty) {
                                for (var image in product.images!) {
                                  await FirebaseStorage.instance
                                      .refFromURL(image)
                                      .delete()
                                      .catchError(
                                    (error) {
                                      print(error);
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        SnackBar(
                                          content: Text(
                                              'Failed to delete product images'),
                                        ),
                                      );
                                    },
                                  );
                                }
                              }
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text('Product deleted'),
                                ),
                              );
                              Navigator.of(context).pop();
                            } catch (e) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text('Failed to delete product'),
                                ),
                              );
                              print(e);
                              Navigator.of(context).pop();
                            }
                          },
                          child: Text('Yes')),
                      TextButton(
                          onPressed: () {
                            Navigator.of(context).pop();
                          },
                          child: Text('No')),
                    ]);
              });
        },
        icon: Icon(
          Icons.delete,
          color: Colors.red,
        ));
  }

  Column priceColumn(Product product) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.fromLTRB(0.0, 3.0, 0.0, 0.0),
          child: Text(
            '৳ ${product.offerPrice.toString()}',
            style: TextStyle(
                fontSize: 15.0,
                color: Colors.red[400],
                fontWeight: FontWeight.bold),
          ),
        ),
        Padding(
          padding: EdgeInsets.fromLTRB(0.0, 0.0, 0.0, 2.0),
          child: Text(
            '৳ ${product.price.toString()}',
            style: TextStyle(
                color: Colors.red[100],
                fontSize: 13.0,
                decoration: TextDecoration.lineThrough,
                fontWeight: FontWeight.bold),
          ),
        ),
      ],
    );
  }
}
