class CatalogModel {
  final String itemName;
  final String image;
  final String desc;
  final int price;

  CatalogModel({
    required this.itemName,
    required this.desc,
    required this.image,
    required this.price,
  });

  factory CatalogModel.fromMap(Map<String, dynamic> map) {
    return CatalogModel(
      itemName: map['name'] ?? '',
      desc: map['description'] ?? '',
      image: map['image'] ?? map['Image'] ?? '',
      price: map['price'] is int
          ? map['price']
          : int.tryParse(map['price'].toString()) ?? 0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': itemName,
      'description': desc,
      'image': image,
      'price': price,
    };
  }
}
