import 'package:geocoding/geocoding.dart';
import 'package:hive_ce/hive_ce.dart';

part 'cached_placemark.g.dart';

/// A Hive-persisted model representing a cached reverse geocoding result with
/// full [Placemark] detail.
///
/// Unlike [CachedGeocode] (which stores only a formatted address string), this
/// model preserves every structured field returned by the platform geocoding
/// API, enabling callers to format or use the data however they need.
///
/// Each entry stores the original coordinates, all placemark fields, and a
/// timestamp for TTL-based expiration.
@HiveType(typeId: 1)
class CachedPlacemark extends HiveObject {
  /// The latitude of the geocoded location.
  @HiveField(0)
  final double latitude;

  /// The longitude of the geocoded location.
  @HiveField(1)
  final double longitude;

  /// When this entry was created (used for TTL expiration).
  @HiveField(2)
  final DateTime timestamp;

  /// The name associated with the placemark.
  @HiveField(3)
  final String? name;

  /// The street associated with the placemark.
  @HiveField(4)
  final String? street;

  /// The abbreviated country name (ISO 3166-1 alpha-2).
  @HiveField(5)
  final String? isoCountryCode;

  /// The name of the country associated with the placemark.
  @HiveField(6)
  final String? country;

  /// The postal code associated with the placemark.
  @HiveField(7)
  final String? postalCode;

  /// The name of the state or province associated with the placemark.
  @HiveField(8)
  final String? administrativeArea;

  /// Additional administrative area information for the placemark.
  @HiveField(9)
  final String? subAdministrativeArea;

  /// The name of the city associated with the placemark.
  @HiveField(10)
  final String? locality;

  /// Additional city-level information for the placemark.
  @HiveField(11)
  final String? subLocality;

  /// The street address associated with the placemark.
  @HiveField(12)
  final String? thoroughfare;

  /// Additional street address information for the placemark.
  @HiveField(13)
  final String? subThoroughfare;

  /// Creates a new [CachedPlacemark] entry.
  CachedPlacemark({
    required this.latitude,
    required this.longitude,
    required this.timestamp,
    this.name,
    this.street,
    this.isoCountryCode,
    this.country,
    this.postalCode,
    this.administrativeArea,
    this.subAdministrativeArea,
    this.locality,
    this.subLocality,
    this.thoroughfare,
    this.subThoroughfare,
  });

  /// Whether this entry has expired given a [maxAge] duration.
  ///
  /// Returns `false` if [maxAge] is `null` (no expiration).
  bool isExpired(Duration? maxAge) {
    if (maxAge == null) return false;
    return DateTime.now().difference(timestamp) > maxAge;
  }

  /// Converts this cached entry back into a [Placemark] instance.
  Placemark toPlacemark() => Placemark(
        name: name,
        street: street,
        isoCountryCode: isoCountryCode,
        country: country,
        postalCode: postalCode,
        administrativeArea: administrativeArea,
        subAdministrativeArea: subAdministrativeArea,
        locality: locality,
        subLocality: subLocality,
        thoroughfare: thoroughfare,
        subThoroughfare: subThoroughfare,
      );

  @override
  String toString() => 'CachedPlacemark(lat: $latitude, lon: $longitude, '
      'name: "$name", locality: "$locality", country: "$country")';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CachedPlacemark &&
          runtimeType == other.runtimeType &&
          latitude == other.latitude &&
          longitude == other.longitude;

  @override
  int get hashCode => Object.hash(latitude, longitude);
}
