class Event {
  final String title;
  final String location;
  final String date;
  final double price;

  Event({
    required this.title,
    required this.location,
    required this.date,
    required this.price,
  });
}

final List<Event> mockEvents = [
  Event(
    title: 'Casa Bacardi on Tour | Lucknow ft. Aditya Rikhari',
    location: 'Lucknow, India',
    date: 'Sun, 21 Sept, 5:00 PM',
    price: 699,
  ),
  Event(
    title: 'Neha Kakkar Live Concert | Delhi Arena',
    location: 'New Delhi, India',
    date: 'Sat, 27 Sept, 7:00 PM',
    price: 1199,
  ),
  Event(
    title: 'Arijit Singh Tour 2025 | Hyderabad Expo',
    location: 'Hyderabad, India',
    date: 'Sun, 05 Oct, 6:00 PM',
    price: 999,
  ),
];
