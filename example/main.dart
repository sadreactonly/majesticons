import 'package:flutter/material.dart';
import 'package:majesticons/majesticons.dart';

void main() {
  runApp(const MaterialApp(
    home: Scaffold(
      body: Center(
        child: Icon(Majesticons.heart_solid, size: 48, color: Colors.red),
      ),
    ),
  ));
}
