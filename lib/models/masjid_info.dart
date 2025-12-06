/// Masjid information model
class MasjidInfo {
  final String name;
  final String address;
  final String phone;
  final String email;
  final String? website;
  final String? googleMapsLink;
  final Map<String, String> socialMedia;

  MasjidInfo({
    required this.name,
    required this.address,
    required this.phone,
    required this.email,
    this.website,
    this.googleMapsLink,
    this.socialMedia = const {},
  });
}

