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

  List<Image> _images = [];
  List<File> _imageFiles = [];
  List<Uint8List> _imageBytes = [];
  List<String> _imageFileUrls = [];
  bool featured = false;
  final nameC = TextEditingController();
  final descriptionC = TextEditingController();
  final priceC = TextEditingController();
  final offerPriceC = TextEditingController();
  final stockC = TextEditingController();
  final scC = TextEditingController();
  final dcC = TextEditingController();

  Future uploadImagesToFirebase(BuildContext context) async {
    if (kIsWeb) {
      for (int i = 0; i < _imageFiles.length; i++) {
        String fileName = basename(_imageFiles.elementAt(i).path);
        var firebaseStorageRef = FirebaseStorage.instance
            .refFromURL('gs://zshop-ccbed.appspot.com')
            .child('images')
            .child('${DateTime.now().toString() + fileName}');
        try {
          UploadTask uploadTask =
              firebaseStorageRef.putData(_imageBytes.elementAt(i));
          var taskSnapshot = await uploadTask.whenComplete(() => null);
          await taskSnapshot.ref.getDownloadURL().then(
            (value) {
              _imageFileUrls.add(value);
            },
          );
        } catch (e) {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text('Image upload Failed')));
        }
      }
    } else {
      for (File file in _imageFiles) {
        String fileName = basename(file.path);
        var firebaseStorageRef = FirebaseStorage.instance
            .refFromURL('gs://zshop-ccbed.appspot.com')
            .child('images')
            .child('${DateTime.now().toString() + fileName}');
        try {
          UploadTask uploadTask = firebaseStorageRef.putFile(file);
          var taskSnapshot = await uploadTask.whenComplete(() => null);
          await taskSnapshot.ref.getDownloadURL().then(
            (value) {
              _imageFileUrls.add(value);
            },
          );
        } catch (e) {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text('Image upload Failed')));
        }
      }
    }
  }

  var productsReference = FirebaseFirestore.instance.collection('products');
  Future uploadProducts(BuildContext context, Product product) async {
    return productsReference.add({
      'name': product.name,
      'featured': product.featured,
      'description': product.description,
      'price': product.price,
      'rating': 0.0,
      'offerPrice': product.offerPrice,
      'deliveryCost': product.deliveryCost,
      'setupCost': product.setupCost,
      'stock': product.stock,
      'images': product.imageString,
      'category': product.category,
    });
  }

  final picker = ImagePicker();
  Future getImage(bool fromGallery) async {
    final pickedFile = fromGallery
        ? await picker.getImage(source: ImageSource.gallery)
        : await picker.getImage(source: ImageSource.camera);

    if (kIsWeb) {
      var bytes = await pickedFile!.readAsBytes();
      _imageBytes.add(bytes);
    }

    setState(() {
      if (kIsWeb) {
        _images.add(Image.network(pickedFile!.path));
      } else {
        _images.add(Image.file(File(pickedFile!.path)));
      }
      _imageFiles.add(File(pickedFile.path));
    });
  }

  @override
  Widget build(BuildContext context) {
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
      body: Form(
        key: _formKey,
        child: ListView(
          children: [
            // Name
            Padding(
              padding: const EdgeInsets.fromLTRB(20.0, 5.0, 20.0, 5.0),
              child: TextFormField(
                controller: nameC,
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
            if (_images.isNotEmpty)
              Container(
                height: 200.0,
                child: CarouselSlider(
                  options: CarouselOptions(
                    height: 400.0,
                    enableInfiniteScroll: false,
                    enlargeCenterPage: true,
                  ),
                  items: _images.map(
                    (i) {
                      return Builder(
                        builder: (BuildContext context) {
                          return Container(
                            width: MediaQuery.of(context).size.width,
                            margin: EdgeInsets.symmetric(horizontal: 5.0),
                            decoration: BoxDecoration(color: Colors.blue),
                            child: Stack(
                              fit: StackFit.expand,
                              children: [
                                Image(
                                  image: i.image,
                                  fit: BoxFit.cover,
                                ),
                                Container(
                                  margin: EdgeInsets.all(70.0),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(100.0),
                                    color: Colors.white,
                                  ),
                                  child: IconButton(
                                    icon: Icon(
                                      Icons.remove,
                                      color: Colors.red[300],
                                    ),
                                    onPressed: () {
                                      setState(
                                        () {
                                          _images.remove(i);
                                        },
                                      );
                                    },
                                  ),
                                )
                              ],
                            ),
                          );
                        },
                      );
                    },
                  ).toList(),
                ),
              ),
            Container(
              width: 80.0,
              color: Colors.grey[200],
              child: Column(
                children: [
                  Padding(
                    padding: EdgeInsets.all(10.0),
                    child: TextButton.icon(
                        onPressed: () {
                          getImage(false);
                        },
                        icon: Icon(Icons.camera),
                        label: Text('Add a photo')),
                  ),
                  Padding(
                    padding: EdgeInsets.all(10.0),
                    child: TextButton.icon(
                        onPressed: () {
                          getImage(true);
                        },
                        icon: Icon(Icons.image),
                        label: Text('Add a photo')),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        label: Text('Submit'),
        onPressed: () async {
          if (_formKey.currentState!.validate()) {
            // Show uploading
            ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text('Uploading')));

            var product = Product(
                name: nameC.text,
                description: descriptionC.text,
                price: int.parse(priceC.text),
                offerPrice: int.parse(offerPriceC.text),
                stock: int.parse(stockC.text),
                category: selectedItem!,
                featured: featured,
                deliveryCost: int.parse(dcC.text),
                setupCost: int.parse(scC.text));

            await uploadImagesToFirebase(context);
            if (_imageFileUrls.isNotEmpty) {
              product.images = _imageFileUrls;
            } else
              product.images = [];
            product.convert();
            await uploadProducts(context, product).then((value) {
              // Show successfull upload
              ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Uploaded Successfully')));

              // Clear the form
              clearForm();
            }).catchError((error) {
              // Show upload failure
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                  content: Text(
                'Upload Failed',
                style: TextStyle(color: Colors.red),
              )));
            });
          }
        },
      ),
    );
  }

  void clearForm() {
    setState(() {
      _formKey.currentState!.reset();
      nameC.clear();
      descriptionC.clear();
      priceC.clear();
      offerPriceC.clear();
      stockC.clear();
      scC.clear();
      dcC.clear();
      selectedItem = null;
      featured = false;
      _images = [];
      _imageFileUrls = [];
      _imageFiles = [];
    });
  }
}
