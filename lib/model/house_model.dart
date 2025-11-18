class HouseModel {
  final String title;
  final String location;
  final double pricePerNight;
  final double rating;
  final String imagePath;
  bool isLiked;

  HouseModel({
    required this.title,
    required this.location,
    required this.pricePerNight,
    required this.rating,
    required this.imagePath,
    this.isLiked = false,
  });
}
