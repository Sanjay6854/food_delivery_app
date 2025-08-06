class Restaurant {
  final String name;
  final String address;
  final String distance;
  final double rating;
  final String image;

  Restaurant({
    required this.name,
    required this.address,
    required this.distance,
    required this.rating,
    required this.image,
  });

  factory Restaurant.fromJson(Map<String, dynamic> json) {
    return Restaurant(
      name: json['name'],
      address: json['address'],
      distance: json['distance'],
      rating: json['rating'].toDouble(),
      image: json['image'],
    );
  }
}
