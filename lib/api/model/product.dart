class Product{
  final int id;
  final String name;
  final String description;
  final String thumbnail;
  final int price;

  Product(this.id, this.name, this.description, this.thumbnail, this.price);

  Product.fromJson(Map<String, dynamic> json): id = json['id'], name = json['name'], description = json['description'],thumbnail = json['thumbnail'], price = json['price'];
}