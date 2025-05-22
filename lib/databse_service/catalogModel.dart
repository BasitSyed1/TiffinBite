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

  // Factory constructor to create a CatalogModel object from a Map
  factory CatalogModel.fromMap(Map<String, dynamic> map) {
    return CatalogModel(
      itemName: map['name'] ?? '',  // Ensure correct key names
      desc: map['description'] ?? '',
      image: map['image'] ?? map['Image'] ?? '',
      price: map['price'] is int ? map['price'] : int.tryParse(map['price'].toString()) ?? 0,
    );
  }

  // Convert object to Map for storing in Firebase
  Map<String, dynamic> toMap() {
    return {
      'name': itemName,
      'description': desc,  // Fixed typo here
      'image': image,
      'price': price,
    };
  }
}
