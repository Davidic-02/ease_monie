import 'package:dio/dio.dart';
import 'package:ease_monie/data/models/directions_response.dart';
import 'package:ease_monie/data/models/places_response.dart';
import 'package:ease_monie/data/retrofit/map_retrofit.dart';
import 'package:ease_monie/data/retrofit/map_retrofit2.dart';

class MapRepository {
  final MapApiService _apiService;
  final RoutingApiService _routingApi;
  final String apiKey = "0f7c36d61e2047f5a99fdf6569d563a5";

  MapRepository(this._apiService , this._routingApi);

  // Search Places
  Future<PlaceResponse> searchPlaces({
    required String categories,
    required String filter,
    required int limit,
  }) async {

    final response = await _apiService.searchPlaces(
      'service.financial',
      'circle:3.3792,6.5244,2000',
      100, // Fetch more results for filtering
      apiKey,
    );

    // If no filter text, return limited results
    if (filter.trim().isEmpty) {
      final limitedFeatures = response.features.take(limit).toList();
      return PlaceResponse(
        type: response.type,
        features: limitedFeatures,
      );
    }

    // Filter results by name on client side
    final filterText = filter.trim().toLowerCase();
    final filteredFeatures = response.features.where((feature) {
      final name = (feature.properties.name ?? '').toLowerCase();
      final address = (feature.properties.address_line1?? '').toLowerCase();
      final city = (feature.properties.city?? '').toLowerCase();

      return name.contains(filterText) ||
          address.contains(filterText) ||
          city.contains(filterText);
    }).take(limit).toList();

    // Return filtered response
    return PlaceResponse(
      type: response.type,
      features: filteredFeatures,
    );
  }

  // Get Directions
  Future<DirectionsResponse> getDirections({
    required String waypoints,
    required String mode,
  }) async {
    try {
      print('🌐 Calling directions API...');
      print('   Waypoints: $waypoints');
      print('   Mode: $mode');

      final response = await _routingApi.getDirections(
        waypoints,
        mode,
        apiKey,
      );

      print('✅ API Response received');
      print('   Features: ${response.features.length}');

      return response;
    } catch (e, stackTrace) {
      print(' Directions API Error: $e');
      print('   Stack: $stackTrace');
      rethrow;
    }
  }}