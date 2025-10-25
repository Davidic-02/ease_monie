import 'package:ease_monie/data/models/directions_response.dart';
import 'package:ease_monie/data/models/places_response.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

abstract class MapState {}
class MapInitial extends MapState {}

  class MapLoading extends MapState {
  final PlaceResponse? previousPlaces;
  final DirectionsResponse? previousDirections;
  final bool isLoadingPlaces;
  final bool isLoadingDirections;
  final bool isFetchingUserLocation;

  MapLoading({
  this.previousPlaces,
  this.previousDirections,
  this.isLoadingPlaces = false,
  this.isLoadingDirections = false,
    this.isFetchingUserLocation = false
  });


}
class MapLoaded extends MapState {
  final PlaceResponse? places;
  final DirectionsResponse? directions;
  final LatLng? userLocation;

  MapLoaded({this.places, this.directions,  this.userLocation,  });
}
class MapError extends MapState {
  final String message;
  MapError(this.message);
}
class MapLocationLoaded extends MapState {
  final Position position;
  MapLocationLoaded({required this.position});
}
