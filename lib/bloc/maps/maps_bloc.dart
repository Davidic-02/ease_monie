import 'package:ease_monie/bloc/otp/otp_event.dart';
import 'package:ease_monie/components/geolocator.dart';
import 'package:ease_monie/data/models/directions_response.dart';
import 'package:ease_monie/data/models/places_response.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ease_monie/data/repos/map_repo.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'maps_events.dart';
import 'maps_states.dart';

class MapBloc extends Bloc<MapEvent, MapState> {
  final MapRepository mapRepository;

  MapBloc(this.mapRepository) : super(MapInitial()) {
    on<SearchPlaceEvent>(_onSearchPlaces);
    on<GetDirectionsEvent>(_onGetDirection);
    on<GetCurrentLocationEvent>(_onGetCurrentLocation);
    on<Initialize>(_initialize);
    add(Initialize());
  }

  Future<void> _initialize(
      Initialize event,
      Emitter<MapState> emit,
      ) async {
    print('loaded');
    add(GetCurrentLocationEvent(useCached: true));
  }

  Future<void> _onSearchPlaces(
      SearchPlaceEvent event,
      Emitter<MapState> emit,
      ) async {
    try {
      PlaceResponse? previousPlaces;
      DirectionsResponse? previousDirections;
      LatLng? previousUserLocation;

      print('🔍 SEARCH: Current state is ${state.runtimeType}'); // ADD

      if (state is MapLoaded) {
        final currentState = state as MapLoaded;
        previousPlaces = currentState.places;
        previousDirections = currentState.directions;
        previousUserLocation = currentState.userLocation;
        print('💾 SEARCH: Saved userLocation: $previousUserLocation'); // ADD
      } else {
        print('⚠️ SEARCH: State is NOT MapLoaded!'); // ADD
      }

      emit(MapLoading(
        previousPlaces: previousPlaces,
        previousDirections: previousDirections,
        isLoadingPlaces: true,
      ));

      final newPlaces = await mapRepository.searchPlaces(
        categories: event.categories,
        filter: event.filter,
        limit: event.limit,
      );

      print('✅ SEARCH: Emitting MapLoaded with userLocation: $previousUserLocation'); // ADD
      emit(MapLoaded(
        places: newPlaces,
        directions: previousDirections,
        userLocation: previousUserLocation,
      ));
    } catch (e) {
      print('❌ SEARCH ERROR: $e'); // ADD
      emit(MapError(e.toString()));
    }
  }
  // -------------------- GET DIRECTIONS --------------------
  Future<void> _onGetDirection(
      GetDirectionsEvent event,
      Emitter<MapState> emit,
      ) async {
    try {
      PlaceResponse? previousPlaces;
      DirectionsResponse? previousDirections;
      LatLng? previousUserLocation; // 🔥 ADD THIS

      if (state is MapLoaded) {
        final currentState = state as MapLoaded;
        previousPlaces = currentState.places;
        previousDirections = currentState.directions;
        previousUserLocation = currentState.userLocation; // 🔥 SAVE IT HERE
      }

      emit(MapLoading(
        previousPlaces: previousPlaces,
        previousDirections: previousDirections,
        isLoadingDirections: true,
      ));

      final waypoints = '${event.origin}|${event.destination}';
      final newDirections = await mapRepository.getDirections(
        waypoints: waypoints,
        mode: event.mode,
      );

      emit(MapLoaded(
        places: previousPlaces,
        directions: newDirections,
        userLocation: previousUserLocation, // 🔥 USE THE SAVED VALUE
      ));
    } catch (e) {
      emit(MapError(e.toString()));
    }
  }

  Future<void> _onGetCurrentLocation(
      GetCurrentLocationEvent event,
      Emitter<MapState> emit,
      ) async {
    try {
      // 🔥 SAVE BEFORE EMITTING
      PlaceResponse? previousPlaces;
      DirectionsResponse? previousDirections;

      if (state is MapLoaded) {
        final currentState = state as MapLoaded;
        previousPlaces = currentState.places;
        previousDirections = currentState.directions;
      }

      emit(MapLoading(
        previousPlaces: previousPlaces,
        previousDirections: previousDirections,
        isLoadingPlaces: false,
        isLoadingDirections: false,
        isFetchingUserLocation: true,
      ));

      final position = await getCurrentLocation(useCachedLocation: event.useCached);
      final userLatLng = LatLng(position.latitude, position.longitude);
      print('📍 LOCATION: Emitting MapLoaded with userLocation: $userLatLng');
      emit(
          MapLoaded(
            places: previousPlaces,  // 🔥 USE SAVED VALUES
            directions: previousDirections,  // 🔥 USE SAVED VALUES
            userLocation: userLatLng,
          )
      );
      print('📍 User location: $userLatLng');
    } catch (e) {
      emit(MapError(e.toString()));
    }
  }
}