import 'package:flutter/material.dart';

MySnakeBar(massage, context) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(massage)));
}
