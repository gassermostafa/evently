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

  Event.fromFireStore(Map<String, dynamic> data)
      : this(
    id: data['id'] ?? '',
    image: data['image'] ?? '',
    title: data['title'] ?? '',
    description: data['description'] ?? '',
    eventName: data['eventName'] ?? '',
    dateTime: data['dateTime'] != null
        ? DateTime.fromMillisecondsSinceEpoch(data['dateTime'])
        : DateTime.now(),
    time: data['time'] ?? '',
    isFavorite: data['isFavorite'] ?? false,
  );

  Map<String, dynamic> toFireStore() {
    return {
      'id': id,
      'image': image,
      'title': title,
      'description': description,
      'eventName': eventName,
      'dateTime': dateTime.millisecondsSinceEpoch,
      'time': time,
      'isFavorite': isFavorite,
    };
  }
}
