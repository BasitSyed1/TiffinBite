class CartItem {
  String id;
  String itemName;
  String image;
  String desc;
  int price;
  int quantity;

  CartItem({
    required this.id,
    required this.itemName,
    required this.image,
    required this.desc,
    required this.price,
    required this.quantity,
  });

  factory CartItem.fromMap(Map<String, dynamic> map) {
    return CartItem(
      itemName: map['itemName'] ?? '',
      id: map['id'] ?? '',
      image: map['image'] ?? '',
      desc: map['desc'] ?? '',
      price: map['price'] ?? 0,
      quantity: map['quantity'] ?? 0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'itemName': itemName,
      'id': id,
      'image': image,
      'desc': desc,
      'price': price,
      'quantity': quantity,
    };
  }
}
