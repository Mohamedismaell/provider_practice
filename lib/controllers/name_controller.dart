import 'package:flutter/material.dart';

class NameController extends ChangeNotifier {
  String? name;

  void changeName(String newName) {
    name = newName;
    notifyListeners();
  }
}
