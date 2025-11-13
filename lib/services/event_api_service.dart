import 'dart:convert';
import 'package:http/http.dart' as http;

class Event {
  final String id;
  final String title;
  final String category;
  final String date;
  final String location;
  final double price;
  final String image;

  Event({
    required this.id,
    required this.title,
    required this.category,
    required this.date,
    required this.location,
    required this.price,
    required this.image,
  });

  factory Event.fromJson(Map<String, dynamic> json) {
    return Event(
      id: json['id'],
      title: json['title'],
      category: json['category'],
      date: json['date'],
      location: json['location'],
      price: (json['price'] as num).toDouble(),
      image: json['image'],
    );
  }
}

class EventApiService {
  static const String baseUrl =
      'https://691488623746c71fe0489d47.mockapi.io/spotly/Events';

  static Future<List<Event>> fetchEvents() async {
    final response = await http.get(Uri.parse(baseUrl));

    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body);
      return data.map((e) => Event.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load events');
    }
  }
}
