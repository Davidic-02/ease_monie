import 'package:json_annotation/json_annotation.dart';

part 'places_response.g.dart';

@JsonSerializable()
class PlaceResponse {
  final String type;
  final List<Feature> features;

  PlaceResponse({
    required this.type,
    required this.features,
  });

  factory PlaceResponse.fromJson(Map<String, dynamic> json) =>
      _$PlaceResponseFromJson(json);

  Map<String, dynamic> toJson() => _$PlaceResponseToJson(this);
}

@JsonSerializable()
class Feature {
  final String type;
  final PlaceProperties properties;
  final Geometry geometry;

  Feature({
    required this.type,
    required this.properties,
    required this.geometry,
  });

  factory Feature.fromJson(Map<String, dynamic> json) =>
      _$FeatureFromJson(json);

  Map<String, dynamic> toJson() => _$FeatureToJson(this);
}

@JsonSerializable()
class PlaceProperties {
  final String? name;
  final String? address_line1;
  final String? address_line2; // ✅ add this too
  final String? formatted; // ✅ this is the most complete address
  final String? city;
  final String? postcode;
  final String? country;
  final List<String>? categories;

  PlaceProperties({
    this.name,
    this.address_line1,
    this.address_line2,
    this.formatted,
    this.city,
    this.postcode,
    this.country,
    this.categories,
  });

  factory PlaceProperties.fromJson(Map<String, dynamic> json) =>
      _$PlacePropertiesFromJson(json);

  Map<String, dynamic> toJson() => _$PlacePropertiesToJson(this);
}


@JsonSerializable()
class Geometry {
  final String type;
  final List<double> coordinates;

  Geometry({required this.type, required this.coordinates});

  factory Geometry.fromJson(Map<String, dynamic> json) =>
      _$GeometryFromJson(json);

  Map<String, dynamic> toJson() => _$GeometryToJson(this);
}