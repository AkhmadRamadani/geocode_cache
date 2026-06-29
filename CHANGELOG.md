# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.1.0] - 2026-06-29

### Added

- `CachedPlacemark` model with full Placemark field caching (typeId: 1)
- `getPlacemarkFromCoordinates()` returns structured `Placemark` objects from cache
- `clearPlacemarkCache()` and `placemarkCacheSize` for placemark cache management
- `allCachedPlacemarks` getter for debugging

## [1.0.0] - 2024-01-01

### Added

- Haversine-based proximity cache for reverse geocoding using Hive CE
- Place search caching via Nominatim with per-query cache keys
- Configurable cache radius, TTL, max size, and Hive box name
- Custom address formatter support
- FIFO eviction when cache reaches max size
- TTL-based stale entry eviction on startup
- Manual cache management: `clearCache()`, `clearGeocodeCache()`, `clearPlaceSearchCache()`, `evictEntriesOlderThan()`
- `copyWith()` on `GeocodeCacheOptions` for easy option modification
- `isExpired()` helper on cache model classes
- Comprehensive API documentation
- Production-ready README with usage examples and architecture diagram

### Changed

- `getAddressFromCoordinates()` now returns `String?` instead of error strings
- Geocoding errors are now rethrown instead of swallowed
- Place search cache box name is derived from the main box name
- Improved assertion messages with actionable guidance

## [0.1.0] - 2024-01-01

### Added

- Initial release
- Basic Haversine-based proximity cache
- Configurable cache radius, TTL, box name, and address formatter
- Manual eviction helpers
