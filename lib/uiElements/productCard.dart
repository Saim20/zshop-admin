import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:zshop_admin/data/data.dart';
import 'package:zshop_admin/services/product.dart';

class ProductCard extends StatelessWidget {
  ProductCard({required this.prod});

  final QueryDocumentSnapshot prod;

  @override
  Widget build(BuildContext context) {
    Product product;

    product = Product(
      id: prod.id,
      name: prod.data()['name'],
      description: prod.data()['description'],
      category: prod.data()['category'],
      featured: prod.data()['featured'],
      price: prod.data()['price'],
      offerPrice: prod.data()['offerPrice'],
      stock: prod.data()['stock'],
      deliveryCost: prod.data()['deliveryCost'],
      setupCost: prod.data()['setupCost'],
      imageString: prod.data()['images'],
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
              Container(
                margin: EdgeInsets.all(10.0),
                child: Hero(
                  tag: product.images![0],
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20.0),
                    child: Image.network(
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
              ),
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
                            SizedBox(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding:
                                        EdgeInsets.fromLTRB(0.0, 3.0, 0.0, 0.0),
                                    child: Text(
                                      '৳ ${product.offerPrice.toString()}',
                                      style: TextStyle(
                                          fontSize: 15.0,
                                          color: Colors.red[400],
                                          fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                  Padding(
                                    padding:
                                        EdgeInsets.fromLTRB(0.0, 0.0, 0.0, 2.0),
                                    child: Text(
                                      '৳ ${product.price.toString()}',
                                      style: TextStyle(
                                          color: Colors.red[100],
                                          fontSize: 13.0,
                                          decoration:
                                              TextDecoration.lineThrough,
                                          fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                ],
                              ),
                              width: 70.0,
                            ),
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
}
