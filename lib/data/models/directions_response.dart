import 'package:json_annotation/json_annotation.dart';

part 'directions_response.g.dart';

@JsonSerializable()
class DirectionsResponse {
  final List<Feature> features;

  DirectionsResponse({required this.features});

  factory DirectionsResponse.fromJson(Map<String, dynamic> json) =>
      _$DirectionsResponseFromJson(json);
}

@JsonSerializable()
class Feature {
  final Properties properties;
  final Geometry geometry;

  Feature({required this.properties, required this.geometry});

  factory Feature.fromJson(Map<String, dynamic> json) =>
      _$FeatureFromJson(json);
}

@JsonSerializable()
class Properties {
  final double distance;
  final double time;
  final Formatted? formatted;
  final List<RouteStep> steps;
  final List<double>? start_point;
  final List<double>? end_point;

  Properties({
    required this.distance,
    required this.time,
    this.formatted,
    required this.steps,
    this.start_point,
    this.end_point,
  });

  factory Properties.fromJson(Map<String, dynamic> json) =>
      _$PropertiesFromJson(json);
}

@JsonSerializable()
class RouteStep {
  final Instruction instruction;
  final double distance;
  final double time;

  RouteStep({
    required this.instruction,
    required this.distance,
    required this.time,
  });

  factory RouteStep.fromJson(Map<String, dynamic> json) =>
      _$RouteStepFromJson(json);
}

@JsonSerializable()
class Instruction {
  final String text;

  Instruction({required this.text});

  factory Instruction.fromJson(Map<String, dynamic> json) =>
      _$InstructionFromJson(json);
}

@JsonSerializable()
class Formatted {
  final String distance;
  final String duration;

  Formatted({required this.distance, required this.duration});

  factory Formatted.fromJson(Map<String, dynamic> json) =>
      _$FormattedFromJson(json);
}

@JsonSerializable()
class Geometry {
  final String type;
  final List<List<double>> coordinates;

  Geometry({required this.type, required this.coordinates});

  factory Geometry.fromJson(Map<String, dynamic> json) =>
      _$GeometryFromJson(json);
}
