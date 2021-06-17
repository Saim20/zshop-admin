import 'dart:io';
import 'dart:typed_data';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:path/path.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:image_picker/image_picker.dart';
import 'package:zshop_admin/services/product.dart';

class EditPage extends StatefulWidget {
  @override
  _EditPageState createState() => _EditPageState();
}

class _EditPageState extends State<EditPage> {
  final _formKey = GlobalKey<FormState>();
  bool hasChanged = false;
  bool onceFlag = false;

  Product? product;

  static const Categories = [
    'Electronics',
    'Food',
    'Furniture',
    'Crockeries',
    'Tools and Accessories',
    'Others',
    'Pump and Machineries',
    'Gifts and Toys',
    'Bicylce and Tricycle',
    'Fashion'
  ];
  String? selectedItem;

  bool featured = false;
  final nameC = TextEditingController();
  final descriptionC = TextEditingController();
  final priceC = TextEditingController();
  final offerPriceC = TextEditingController();
  final stockC = TextEditingController();
  final scC = TextEditingController();
  final dcC = TextEditingController();

  Future updateProducts(BuildContext context, Product product) async {
    return FirebaseFirestore.instance
        .collection('products')
        .doc(product.id)
        .update({
      'name': product.name,
      'featured': product.featured,
      'description': product.description,
      'price': product.price,
      'offerPrice': product.offerPrice,
      'deliveryCost': product.deliveryCost,
      'setupCost': product.setupCost,
      'stock': product.stock,
      'category': product.category,
    }).then((value) {
      // Show successfull upload
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Updated Successfully')));
    }).catchError((error) {
      // Show upload failure
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(
        'Update Failed',
        style: TextStyle(color: Colors.red),
      )));
    });
  }

  @override
  Widget build(BuildContext context) {
    var data;
    if (!onceFlag) {
      data = ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
      product = data['product'];
      featured = product!.featured;
      nameC.text = product!.name;
      descriptionC.text = product!.description;
      priceC.text = product!.price.toString();
      offerPriceC.text = product!.offerPrice.toString();
      stockC.text = product!.stock.toString();
      scC.text = product!.setupCost.toString();
      dcC.text = product!.deliveryCost.toString();
      selectedItem = product!.category;
      onceFlag = true;
    }

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(70.0),
        child: AppBar(
          iconTheme: IconThemeData(color: Colors.blue),
          elevation: 0.0,
          backgroundColor: Colors.transparent,
          title: Container(
            child: Text(
              'Edit Product',
              style: TextStyle(
                  color: Colors.blue,
                  fontWeight: FontWeight.w300,
                  fontSize: 30.0),
            ),
          ),
        ),
      ),
      backgroundColor: Colors.grey[100],
      body: Form(
        key: _formKey,
        child: ListView(
          children: [
            // Name
            Padding(
              padding: const EdgeInsets.fromLTRB(20.0, 5.0, 20.0, 5.0),
              child: TextFormField(
                controller: nameC,
                onChanged: (value) {
                  checkChanged();
                },
                keyboardType: TextInputType.name,
                decoration: InputDecoration(
                  alignLabelWithHint: true,
                  labelText: 'Product Name',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value == '') {
                    return 'Please enter a name';
                  }
                  return null;
                },
              ),
            ),
            // Category
            Padding(
              padding: const EdgeInsets.fromLTRB(25.0, 0.0, 25.0, 0.0),
              child: DropdownButtonFormField(
                validator: (value) {
                  if (value == null || value == '')
                    return 'Please select a category';
                  return null;
                },
                hint: Text('Select a category'),
                items: Categories.map((e) {
                  return DropdownMenuItem(
                    child: SizedBox(
                      width: MediaQuery.of(context).size.width - 100,
                      child: Text(e),
                    ),
                    value: e,
                  );
                }).toList(),
                onChanged: (value) {
                  checkChanged();
                  setState(() {
                    selectedItem = value.toString();
                  });
                },
                value: selectedItem,
              ),
            ),
            // Featured Flag
            Padding(
                padding: const EdgeInsets.fromLTRB(20.0, 5.0, 20.0, 5.0),
                child: CheckboxListTile(
                  title: Text('Set as FEATURED'),
                  value: featured,
                  onChanged: (value) {
                    setState(() {
                      featured = value!;
                    });
                  },
                )),
            // Price
            Padding(
              padding: const EdgeInsets.fromLTRB(20.0, 5.0, 20.0, 5.0),
              child: TextFormField(
                controller: priceC,
                onChanged: (value) {
                  checkChanged();
                },
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  alignLabelWithHint: true,
                  labelText: 'Price',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a price';
                  }
                  return null;
                },
              ),
            ),
            // OfferPrice
            Padding(
              padding: const EdgeInsets.fromLTRB(20.0, 5.0, 20.0, 5.0),
              child: TextFormField(
                controller: offerPriceC,
                onChanged: (value) {
                  checkChanged();
                },
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  alignLabelWithHint: true,
                  labelText: 'Offer Price',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter an offer price';
                  }
                  return null;
                },
              ),
            ),
            // Setup cost
            Padding(
              padding: const EdgeInsets.fromLTRB(20.0, 5.0, 20.0, 5.0),
              child: TextFormField(
                controller: scC,
                onChanged: (value) {
                  checkChanged();
                },
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  alignLabelWithHint: true,
                  labelText: 'Setup Cost',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a setup cost';
                  }
                  return null;
                },
              ),
            ),
            // Delivery cost
            Padding(
              padding: const EdgeInsets.fromLTRB(20.0, 5.0, 20.0, 5.0),
              child: TextFormField(
                controller: dcC,
                onChanged: (value) {
                  checkChanged();
                },
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  alignLabelWithHint: true,
                  labelText: 'Delivery Cost',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a delivery cost';
                  }
                  return null;
                },
              ),
            ),
            // Stock
            Padding(
              padding: const EdgeInsets.fromLTRB(20.0, 5.0, 20.0, 5.0),
              child: TextFormField(
                controller: stockC,
                onChanged: (value) {
                  checkChanged();
                },
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'Stock',
                  alignLabelWithHint: true,
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a stock';
                  }
                  return null;
                },
              ),
            ),
            // Description
            Padding(
              padding: const EdgeInsets.fromLTRB(20.0, 5.0, 20.0, 5.0),
              child: TextFormField(
                controller: descriptionC,
                maxLength: 2000,
                maxLines: 20,
                onChanged: (value) {
                  checkChanged();
                },
                keyboardType: TextInputType.text,
                decoration: InputDecoration(
                  labelText: 'Description',
                  alignLabelWithHint: true,
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a description';
                  }
                  return null;
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: hasChanged
          ? FloatingActionButton.extended(
              label: Text('Update'),
              onPressed: () async {
                if (_formKey.currentState!.validate()) {
                  // Show uploading
                  ScaffoldMessenger.of(context)
                      .showSnackBar(SnackBar(content: Text('Updating')));

                  product!.name = nameC.text;
                  product!.description = descriptionC.text;
                  product!.price = int.parse(priceC.text);
                  product!.offerPrice = int.parse(offerPriceC.text);
                  product!.stock = int.parse(stockC.text);
                  product!.category = selectedItem!;
                  product!.featured = featured;
                  product!.deliveryCost = int.parse(dcC.text);
                  product!.setupCost = int.parse(scC.text);

                  await updateProducts(context, product!);
                }
              },
            )
          : null,
    );
  }

  checkChanged() {
    bool change = false;
    if (product!.name != nameC.text) {
      change = true;
    }
    if (product!.description != descriptionC.text) {
      change = true;
    }
    if (product!.price != int.parse(priceC.text)) {
      change = true;
    }
    if (product!.offerPrice != int.parse(offerPriceC.text)) {
      change = true;
    }
    if (product!.stock != int.parse(stockC.text)) {
      change = true;
    }
    if (product!.category != selectedItem!) {
      change = true;
    }
    if (product!.featured != featured) {
      change = true;
    }
    if (product!.deliveryCost != int.parse(dcC.text)) {
      change = true;
    }
    if (product!.setupCost != int.parse(scC.text)) {
      change = true;
    }

    if (change && hasChanged != true) {
      setState(() {
        hasChanged = true;
      });
    } else if (!change && hasChanged == true) {
      setState(() {
        hasChanged = false;
      });
    }
  }
}
