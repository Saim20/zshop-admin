class Product {
  String name;
  String description;
  String category;
  String id;
  int price;
  int offerPrice;
  int stock;
  int deliveryCost;
  int setupCost;
  bool featured;
  List<String>? images;
  String imageString;

  Product(
      {this.name: '',
      this.description: '',
      this.images,
      this.featured: false,
      this.category: '',
      this.imageString: '',
      this.offerPrice: 0,
      this.price: 0,
      this.deliveryCost: 0,
      this.setupCost: 0,
      this.stock: 0,
      this.id:'',});

  void convert() {
    if (this.imageString == '')
      this.imageString = this
          .images
          .toString()
          .substring(1, this.images.toString().length - 1);
    else if (this.imageString != '')
      this.images = imageString.split(',').map((e) => e.trim()).toList();
  }
}
