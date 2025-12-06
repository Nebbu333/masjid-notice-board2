/// Event model for masjid events
class Event {
  final String id;
  final String name;
  final String description;
  final String fullDetails;
  final String date;
  final String time;
  final String? imageUrl;
  final String location;

  Event({
    required this.id,
    required this.name,
    required this.description,
    required this.fullDetails,
    required this.date,
    required this.time,
    this.imageUrl,
    required this.location,
  });
}

