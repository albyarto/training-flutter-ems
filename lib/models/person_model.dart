import 'package:flutter/material.dart';

// Mixin for adding basic dummy print methods
mixin PersonActions {
  void sayHello() {
    debugPrint("Hello, I'm a person!");
  }
}

// Inheritance demo: base class extended by Person
class Contact {
  final String id;
  final String name;
  final String email;

  const Contact({required this.id, required this.name, required this.email});
}

// OOP Concept: Class and Inheritance
class Person extends Contact with PersonActions {
  final String imageUrl;
  final DateTime createdAt;

  // OOP Concept: Constructor
  const Person({
    required super.id,
    required super.name,
    required super.email,
    required this.imageUrl,
    required this.createdAt,
  });
}
