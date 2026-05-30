import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppsettingProvider extends ChangeNotifier {
  bool OnBoardingCompeleted = false;

  Future<void> compeleteOnBoarding() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setBool("OnBoardingCompeleted", true);
    log("value is true");

    OnBoardingCompeleted = true;
    notifyListeners();

  }
  
    Future<void> getOnBoardingstatus() async {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      final bool? OnBoardingReadData = prefs.getBool("OnBoardingCompeleted");
      print( "The value is:$OnBoardingReadData");
      OnBoardingCompeleted=OnBoardingReadData??false;
      notifyListeners();
    }
}
