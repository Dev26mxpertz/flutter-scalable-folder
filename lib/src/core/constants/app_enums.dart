enum TripType { solo, group, family }
enum TravelMode { bus, train, flight, car, walk }

extension TripTypeExt on TripType {
  String get label {
    switch (this) {
      case TripType.solo: return "Solo";
      case TripType.group: return "Group";
      case TripType.family: return "Family";
    }
  }
}
