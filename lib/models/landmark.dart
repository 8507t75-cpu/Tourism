class Landmark {
  final String id;
  final String name;
  final String nameEn;
  final String location;
  final String locationEn;
  final String description;
  final String descriptionEn;
  final String imageUrl;
  final String category;
  final String categoryEn;
  final String? detailedInfo;
  final String? detailedInfoEn;
  final String mapUrl;

  const Landmark({
    required this.id,
    required this.name,
    required this.nameEn,
    required this.location,
    required this.locationEn,
    required this.description,
    required this.descriptionEn,
    required this.imageUrl,
    required this.category,
    required this.categoryEn,
    required this.mapUrl,
    this.detailedInfo,
    this.detailedInfoEn,
  });
}
