import 'package:flutter/material.dart';

class DataProvider extends ChangeNotifier{
  String name="Joudy";
  void updatename(String newname){
    name=newname;
    notifyListeners();
  }
}