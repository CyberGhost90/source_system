import 'dart:ffi';

class UnregisteredUser {
  final String id;
  final String name;
  final String phone;
  final String? flight; // NEW: Optional image URL
  final Float? price;
  final DateTime? departureTime;
  final DateTime? createdAt;
  UnregisteredUser({
    required this.id,
    required this.name,
    required this.phone,
    this.flight,
    this.price,
    this.departureTime,
    this.createdAt,
  });
  // Convert JSON → User (from Supabase)
  factory UnregisteredUser.fromJson(Map<String, dynamic> json) {
    return UnregisteredUser(
      id: json['id'].toString(),
      name: json['name'] ?? '',
      phone: json['phone'] ?? '',
      flight: json['flight'],
      price: json['price'] as Float?,
      departureTime: json['departure_time'] != null
          ? DateTime.parse(json['departure_time'])
          : null,
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : null,
    );
  }
  // Convert User → JSON (for Supabase)
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'phone': phone,
      'flight': flight,
      'price': price,
      'departure_time': departureTime?.toIso8601String(),
      'created_at': createdAt?.toIso8601String(),
    };
  }
}
