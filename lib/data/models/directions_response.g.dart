// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'directions_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DirectionsResponse _$DirectionsResponseFromJson(Map<String, dynamic> json) =>
    DirectionsResponse(
      features: (json['features'] as List<dynamic>)
          .map((e) => Feature.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$DirectionsResponseToJson(DirectionsResponse instance) =>
    <String, dynamic>{
      'features': instance.features,
    };

Feature _$FeatureFromJson(Map<String, dynamic> json) => Feature(
      properties:
          Properties.fromJson(json['properties'] as Map<String, dynamic>),
      geometry: Geometry.fromJson(json['geometry'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$FeatureToJson(Feature instance) => <String, dynamic>{
      'properties': instance.properties,
      'geometry': instance.geometry,
    };

Properties _$PropertiesFromJson(Map<String, dynamic> json) => Properties(
      distance: (json['distance'] as num).toDouble(),
      time: (json['time'] as num).toDouble(),
      formatted: json['formatted'] == null
          ? null
          : Formatted.fromJson(json['formatted'] as Map<String, dynamic>),
      steps: (json['steps'] as List<dynamic>)
          .map((e) => RouteStep.fromJson(e as Map<String, dynamic>))
          .toList(),
      start_point: (json['start_point'] as List<dynamic>?)
          ?.map((e) => (e as num).toDouble())
          .toList(),
      end_point: (json['end_point'] as List<dynamic>?)
          ?.map((e) => (e as num).toDouble())
          .toList(),
    );

Map<String, dynamic> _$PropertiesToJson(Properties instance) =>
    <String, dynamic>{
      'distance': instance.distance,
      'time': instance.time,
      'formatted': instance.formatted,
      'steps': instance.steps,
      'start_point': instance.start_point,
      'end_point': instance.end_point,
    };

RouteStep _$RouteStepFromJson(Map<String, dynamic> json) => RouteStep(
      instruction:
          Instruction.fromJson(json['instruction'] as Map<String, dynamic>),
      distance: (json['distance'] as num).toDouble(),
      time: (json['time'] as num).toDouble(),
    );

Map<String, dynamic> _$RouteStepToJson(RouteStep instance) => <String, dynamic>{
      'instruction': instance.instruction,
      'distance': instance.distance,
      'time': instance.time,
    };

Instruction _$InstructionFromJson(Map<String, dynamic> json) => Instruction(
      text: json['text'] as String,
    );

Map<String, dynamic> _$InstructionToJson(Instruction instance) =>
    <String, dynamic>{
      'text': instance.text,
    };

Formatted _$FormattedFromJson(Map<String, dynamic> json) => Formatted(
      distance: json['distance'] as String,
      duration: json['duration'] as String,
    );

Map<String, dynamic> _$FormattedToJson(Formatted instance) => <String, dynamic>{
      'distance': instance.distance,
      'duration': instance.duration,
    };

Geometry _$GeometryFromJson(Map<String, dynamic> json) => Geometry(
      type: json['type'] as String,
      coordinates: (json['coordinates'] as List<dynamic>)
          .map((e) =>
              (e as List<dynamic>).map((e) => (e as num).toDouble()).toList())
          .toList(),
    );

Map<String, dynamic> _$GeometryToJson(Geometry instance) => <String, dynamic>{
      'type': instance.type,
      'coordinates': instance.coordinates,
    };
