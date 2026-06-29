/// A Flutter package for caching reverse geocoding and place search results
/// locally using Hive CE.
///
/// Coordinates within a configurable radius (default 10 m) of a previously
/// resolved location are served from cache, saving geocoding API quota.
///
/// ## Quick start
///
/// ```dart
/// import 'package:geocode_cache/geocode_cache.dart';
///
/// // Configure (optional — call before init)
/// GeocodingService.instance.configure(
///   options: const GeocodeCacheOptions(
///     cacheRadiusMeters: 15,
///     maxAge: Duration(days: 7),
///   ),
/// );
///
/// // Initialise once
/// await GeocodingService.instance.init();
///
/// // Use anywhere
/// final address = await GeocodingService.instance
///     .getAddressFromCoordinates(-8.6705, 115.2126);
/// print(address);
/// ```
///
/// ## Features
///
/// - Haversine-based proximity matching with configurable radius
/// - Optional TTL (time-to-live) for cache entries
/// - Place search caching via Nominatim
/// - Custom address formatting
/// - LRU-style eviction when cache reaches max size
/// - Manual cache management (clear, evict stale entries)
library geocode_cache;

export 'src/cached_geocode.dart';
export 'src/cached_place_search.dart';
export 'src/cached_placemark.dart';
export 'src/geocode_cache_options.dart';
export 'src/geocoding_service.dart';
