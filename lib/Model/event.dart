class Event {
  static const String collectionName = 'Events';

  String id;
  String image;
  String title;
  String description;
  String eventName;
  DateTime dateTime;
  String time;
  bool isFavorite;

  Event({
    this.id = '',
    required this.dateTime,
    required this.description,
    required this.eventName,
    required this.image,
    required this.time,
    required this.title,
    this.isFavorite = false,
  });

  // 👇 IMPROVED: Added null safety checks (??)
  Event.fromFireStore(Map<String, dynamic> data, String docId)
      : this(
    id: docId,
    // If 'image' is null, use empty string ''
    image: data['image'] ?? '',
    title: data['title'] ?? '',
    description: data['description'] ?? '',
    eventName: data['eventName'] ?? '',
    // Handle date carefully: check for null, default to current time or epoch 0
    dateTime: DateTime.fromMillisecondsSinceEpoch(data['dateTime'] ?? 0),
    time: data['time'] ?? '',
    isFavorite: data['isFavorite'] ?? false,
  );

  Map<String, dynamic> toFireStore() {
    return {
      'image': image,
      'title': title,
      'description': description,
      'eventName': eventName,
      // Storing as int (milliseconds) is fine
      'dateTime': dateTime.millisecondsSinceEpoch,
      'time': time,
      'isFavorite': isFavorite,
    };
  }
}