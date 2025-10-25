abstract class MapEvent {}

class SearchPlaceEvent extends MapEvent {
  final String categories;
  final String filter;
  final int limit;
  final String apiKey;

  SearchPlaceEvent({
    required this.categories,
    required this.filter,
    required this.limit,
    required this.apiKey,
  });
}

class Initialize extends MapEvent{
}

class GetDirectionsEvent extends MapEvent {
  final String origin;
  final String destination;
  final String apiKey;
  final String mode;

  GetDirectionsEvent({
    required this.origin,
    required this.destination,
    required this.apiKey,
    this.mode = "drive"
  });
}

class GetCurrentLocationEvent extends MapEvent {
  final bool useCached;
  GetCurrentLocationEvent({this.useCached = false});
}

