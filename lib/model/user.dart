import 'dart:nativewrappers/_internal/vm/lib/ffi_native_type_patch.dart';

class User {
  final String id;
  final String name;
  final String phone;
  final String email;
  final String? flight; // NEW: Optional image URL
  final Float? price;
  final DateTime? departureTime;
  User({
    required this.id,
    required this.name,
    required this.phone,
    required this.email,
    this.flight,
    this.price,
    this.departureTime,
  });
  // Convert JSON → User (from Supabase)
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'].toString(),
      name: json['name'] ?? '',
      phone: json['phone'] ?? '',
      email: json['email'] ?? '',
      flight: json['flight'],
      price: json['price'] as Float?,
      departureTime: json['departure_time'] != null
          ? DateTime.parse(json['departure_time'])
          : null,
    );
  }
  // Convert User → JSON (for Supabase)
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'phone': phone,
      'email': email,
      if (flight != null) 'flight': flight,
      if (price != null) 'price': price,
      if (departureTime != null)
        'departure_time': departureTime!.toIso8601String(),
    };
  }
}
