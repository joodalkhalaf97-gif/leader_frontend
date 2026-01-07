class MenuItem {
  final int id;
  final String name;
  final double price;
  final String description;

  MenuItem({
    required this.id,
    required this.name,
    required this.price,
    this.description = '',
  });

  factory MenuItem.fromJson(Map<String, dynamic> json) {
    return MenuItem(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      price: (json['price'] ?? 0).toDouble(),
      description: json['description'] ?? '',
    );
  }
}
