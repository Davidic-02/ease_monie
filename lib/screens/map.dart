import 'package:ease_monie/components/constant.dart';
import 'package:ease_monie/data/models/places_response.dart' as places;
import 'package:ease_monie/data/models/directions_response.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ease_monie/bloc/maps/maps_bloc.dart';
import 'package:ease_monie/bloc/maps/maps_events.dart';
import 'package:ease_monie/bloc/maps/maps_states.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_map_cache/flutter_map_cache.dart';
import 'package:dio_cache_interceptor/dio_cache_interceptor.dart';

class MapScreen extends HookWidget {
  @override
  Widget build(BuildContext context) {
    final isMapReady = useState(false);
    final routePolyline = useState<Polyline?>(null);
    final userMarker = useState<Marker?>(null);
    final searchMarkers = useState<List<Marker>>([]);
    final searchController = useTextEditingController();
    final mapController = useMemoized(() => MapController());
    final selectedFeature = useState<places.Feature?>(null);
    final debugInfo = useState<String>('No route yet');

    useEffect(() {
      return () => mapController.dispose();
    }, []);

    return Scaffold(
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.my_location),
        onPressed: () {
          context.read<MapBloc>().add(GetCurrentLocationEvent(useCached: true));
        },
      ),
      body: Stack(
        children: [
          BlocListener<MapBloc, MapState>(
            listener: (context, state) {
              print('🔵 State changed: ${state.runtimeType}');

              // Handle user location
              if (state is MapLoaded && state.userLocation != null) {
                // Convert Google Maps LatLng to flutter_map LatLng
                final userLatLng = LatLng(
                  state.userLocation!.latitude,
                  state.userLocation!.longitude,
                );
                print('📍 User location in MapLoaded: $userLatLng');

                if (userMarker.value == null) {
                  if(isMapReady.value){
                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      mapController.move(userLatLng, 15.0);
                    });
                  }
                  userMarker.value = Marker(
                    point: userLatLng,
                    width: 40,
                    height: 40,
                    child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.blue,
                        border: Border.all(color: Colors.white, width: 3),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.3),
                            blurRadius: 6,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                    ),
                  );
                }
              }

              // Handle search results
              if (state is MapLoaded && state.places != null) {
                print('🔍 Search results: ${state.places!.features.length} places found');
                final markers = state.places!.features.map((feature) {
                  final lat = feature.geometry.coordinates[1];
                  final lng = feature.geometry.coordinates[0];

                  return Marker(
                    point: LatLng(lat, lng),
                    width: 80,
                    height: 70,
                    child: GestureDetector(
                      onTap: () async {
                        print('🎯🎯🎯 MARKER TAPPED: ${feature.properties.name}');
                        print('🎯 Lat: $lat, Lng: $lng');
                        WidgetsBinding.instance.addPostFrameCallback((_) {
                          mapController.move(LatLng(lat, lng), 16.0);
                        });
                        selectedFeature.value = feature;

                        // Get user location from state
                        final currentState = context.read<MapBloc>().state;
                        print('🔵 Current state when tapped: ${currentState.runtimeType}');

                        if (currentState is MapLoaded && currentState.userLocation != null) {
                          final userLat = currentState.userLocation!.latitude;
                          final userLng = currentState.userLocation!.longitude;
                          final destination = '$lat,$lng';
                          final origin = '$userLat,$userLng';

                          print('🚗 Requesting directions:');
                          print('   Origin: $origin');
                          print('   Destination: $destination');

                          context.read<MapBloc>().add(GetDirectionsEvent(
                            origin: origin,
                            destination: destination,
                            apiKey: apiKey,
                          ));
                        } else {
                          print('⚠️ User location not available');
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Please wait for your location to load'),
                              backgroundColor: Colors.orange,
                            ),
                          );
                        }

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(feature.properties.name ?? 'Unnamed Place'),
                            duration: const Duration(seconds: 2),
                          ),
                        );
                      },
                      child: Column(
                        children: [
                          const Icon(Icons.location_on, color: Colors.red, size: 40),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 4),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              feature.properties.name ?? 'Unnamed place',
                              style: const TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList();
                searchMarkers.value = markers;
                print('✅ Markers updated with ${markers.length} items');
                if (markers.isNotEmpty) {
                  final firstMarker = markers.first;
                  if(isMapReady.value){
                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      mapController.move(firstMarker.point, 14.0);
                    });
                  }
                }
              }

              // Handle directions
              if (state is MapLoaded && state.directions != null) {
                print('🛣️ Directions received!');
                print('   Features count: ${state.directions!.features.length}');

                if (state.directions!.features.isNotEmpty) {
                  final coordinates = state.directions!.features.first.geometry.coordinates;
                  print('   Coordinates count: ${coordinates.length}');

                  final points = coordinates
                      .map((coord) => LatLng(coord[1], coord[0]))
                      .toList();

                  print('   Points created: ${points.length}');

                  routePolyline.value = Polyline(
                    points: points,
                    strokeWidth: 5.0,
                    color: Colors.blue,
                    borderStrokeWidth: 2.0,
                    borderColor: Colors.white,
                  );

                  debugInfo.value = 'Route: ${points.length} points';
                  print('✅ Polyline created with ${points.length} points');

                  if (points.isNotEmpty && isMapReady.value) {
                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      fitMapToRoute(mapController, points, padding: 50);
                    });
                  }
                } else {
                  print('⚠️ No features in directions response');
                  debugInfo.value = 'No route features';
                }
              }

              // Handle errors
              if (state is MapError) {
                print('❌ Error: ${state.message}');
                debugInfo.value = 'Error: ${state.message}';
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Error: ${state.message}'),
                    backgroundColor: Colors.red,
                    duration: const Duration(seconds: 3),
                  ),
                );
              }
            },

            child: BlocBuilder<MapBloc, MapState>(
              builder: (context, state) {
                final allMarkers = [
                  if (userMarker.value != null) userMarker.value!,
                  ...searchMarkers.value,
                ];

                print('🗺️ Building map with ${allMarkers.length} markers and polyline: ${routePolyline.value != null}');

                return FlutterMap(
                  mapController: mapController,
                  options: MapOptions(
                      initialCenter: LatLng(6.5244, 3.3792),
                      initialZoom: 13.0,
                      onMapReady: (){
                        print('Map is Ready');
                        isMapReady.value = true;
                      }
                  ),
                  children: [
                    TileLayer(
                      urlTemplate:
                      'https://maps.geoapify.com/v1/tile/osm-bright/{z}/{x}/{y}.png?apiKey=0f7c36d61e2047f5a99fdf6569d563a5',
                      subdomains: ['a', 'b', 'c'],
                      tileProvider: CachedTileProvider(store: MemCacheStore()),
                    ),
                    if (routePolyline.value != null)
                      PolylineLayer(
                        polylines: [routePolyline.value!],
                      ),
                    MarkerLayer(markers: allMarkers),
                  ],
                );
              },
            ),
          ),

          // Search bar
          Positioned(
            top: 80,
            left: 15,
            right: 15,
            child: Material(
              elevation: 6,
              borderRadius: BorderRadius.circular(30),
              child: TextField(
                controller: searchController,
                decoration: InputDecoration(
                  hintText: "Search places...",
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: searchController.text.isNotEmpty
                      ? IconButton(
                    icon: const Icon(Icons.clear),
                    onPressed: () {
                      searchController.clear();
                      searchMarkers.value = [];
                      routePolyline.value = null;
                    },
                  )
                      : null,
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                ),
                onChanged: (value) {
                  if (value.isEmpty) {
                    searchMarkers.value = [];
                    return;
                  }

                  if (value.length < 2) return;

                  context.read<MapBloc>().add(SearchPlaceEvent(
                    categories: 'service.financial',
                    filter: value,
                    limit: 10,
                    apiKey: '0f7c36d61e2047f5a99fdf6569d563a5',
                  ));
                },
              ),
            ),
          ),

          // Loading indicator
          BlocBuilder<MapBloc, MapState>(
            builder: (context, state) {
              if (state is MapLoading) {
                return Positioned(
                  top: 100,
                  left: 0,
                  right: 0,
                  child: Center(
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: const CircularProgressIndicator(),
                      ),
                    ),
                  ),
                );
              }
              return const SizedBox.shrink();
            },
          ),

          // Selected place card
          HookBuilder(
            builder: (context) {
              final props = selectedFeature.value?.properties;
              final address = props?.formatted ??
                  props?.address_line1 ??
                  props?.address_line2 ??
                  ((props?.city ?? '').isNotEmpty || (props?.country ?? '').isNotEmpty
                      ? '${props?.city ?? ''}, ${props?.country ?? ''}'
                      : 'No address available');

              return Positioned(
                bottom: 80,
                left: 20,
                right: 20,
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black26,
                        blurRadius: 6,
                        offset: Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Selected Place",
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                      ),
                      const SizedBox(height: 4),
                      if (selectedFeature.value != null) ...[
                        Text(address),
                      ] else ...[
                        const Text("Tap a marker to view details"),
                      ],
                    ],
                  ),
                ),
              );
            },
          ),

          // Debug overlay
          Positioned(
            bottom: 20,
            left: 20,
            child: BlocBuilder<MapBloc, MapState>(
              builder: (context, state) {
                return Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.black87,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'State: ${state.runtimeType}',
                        style: const TextStyle(color: Colors.white, fontSize: 10),
                      ),
                      if (state is MapLoaded)
                        Text(
                          'User: ${state.userLocation != null ? "✅" : "❌"}',
                          style: TextStyle(
                            color: state.userLocation != null ? Colors.green : Colors.red,
                            fontSize: 10,
                          ),
                        ),
                      Text(
                        'Markers: ${searchMarkers.value.length}',
                        style: const TextStyle(color: Colors.white, fontSize: 10),
                      ),
                      Text(
                        'Route: ${routePolyline.value != null ? "${routePolyline.value!.points.length} pts" : "None"}',
                        style: TextStyle(
                          color: routePolyline.value != null ? Colors.green : Colors.red,
                          fontSize: 10,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  void fitMapToRoute(MapController mapController, List<LatLng> points, {double padding = 50}) {
    if (points.isEmpty) return;

    double minLat = points.map((p) => p.latitude).reduce((a, b) => a < b ? a : b);
    double maxLat = points.map((p) => p.latitude).reduce((a, b) => a > b ? a : b);
    double minLng = points.map((p) => p.longitude).reduce((a, b) => a < b ? a : b);
    double maxLng = points.map((p) => p.longitude).reduce((a, b) => a > b ? a : b);

    final center = LatLng((minLat + maxLat) / 2, (minLng + maxLng) / 2);

    double latDiff = maxLat - minLat;
    double lngDiff = maxLng - minLng;
    double maxDiff = latDiff > lngDiff ? latDiff : lngDiff;
    double zoom = 13 - (maxDiff * 10);

    print('📏 Fitting map to route: center=$center, zoom=$zoom');
    mapController.move(center, zoom.clamp(3.0, 18.0));
  }
}