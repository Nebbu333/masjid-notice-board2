/// Announcement model for masjid notices
class Announcement {
  final String id;
  final String title;
  final String description;
  final String fullContent;
  final String date;
  final String? imageUrl;
  final bool isRead;

  Announcement({
    required this.id,
    required this.title,
    required this.description,
    required this.fullContent,
    required this.date,
    this.imageUrl,
    this.isRead = false,
  });
}

