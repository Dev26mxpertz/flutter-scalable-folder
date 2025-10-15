import 'package:flutter/foundation.dart';

class AppState extends ChangeNotifier {
  String? currentUser;
  Map<String, dynamic>? currentTrip;

  void setUser(String user) {
    currentUser = user;
    notifyListeners();
  }
  void setTrip(Map<String, dynamic> trip) {
    currentTrip = trip;
    notifyListeners();
  }
}
