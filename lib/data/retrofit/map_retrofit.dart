import 'package:dio/dio.dart';
import 'package:ease_monie/data/models/directions_response.dart';
import 'package:ease_monie/data/models/places_response.dart';
import 'package:retrofit/retrofit.dart';

part 'map_retrofit.g.dart';


@RestApi(baseUrl: "https://api.geoapify.com/v2/")
abstract class MapApiService {
  factory MapApiService(Dio dio, {String baseUrl}) = _MapApiService;

  @GET("places")
  Future<PlaceResponse> searchPlaces(
      @Query("categories") String categories,
      @Query("filter") String filter,
      @Query("limit") int limit,
      @Query("apiKey") String apiKey,
      );


}

