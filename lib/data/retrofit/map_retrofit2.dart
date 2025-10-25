

import 'package:dio/dio.dart';
import 'package:ease_monie/data/models/directions_response.dart';
import 'package:ease_monie/data/models/places_response.dart';
import 'package:retrofit/retrofit.dart';

part 'map_retrofit2.g.dart';



@RestApi(baseUrl: "https://api.geoapify.com/v1/")
abstract class RoutingApiService {
  factory RoutingApiService(Dio dio, {String baseUrl}) = _RoutingApiService;

  @GET("routing/route")
  Future<DirectionsResponse> getDirections(
      @Query("waypoints") String waypoints,
      @Query("mode") String mode,
      @Query("apiKey") String apiKey,
      );
}
