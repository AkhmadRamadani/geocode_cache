// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cached_placemark.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class CachedPlacemarkAdapter extends TypeAdapter<CachedPlacemark> {
  @override
  final int typeId = 1;

  @override
  CachedPlacemark read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return CachedPlacemark(
      latitude: fields[0] as double,
      longitude: fields[1] as double,
      timestamp: fields[2] as DateTime,
      name: fields[3] as String?,
      street: fields[4] as String?,
      isoCountryCode: fields[5] as String?,
      country: fields[6] as String?,
      postalCode: fields[7] as String?,
      administrativeArea: fields[8] as String?,
      subAdministrativeArea: fields[9] as String?,
      locality: fields[10] as String?,
      subLocality: fields[11] as String?,
      thoroughfare: fields[12] as String?,
      subThoroughfare: fields[13] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, CachedPlacemark obj) {
    writer
      ..writeByte(14)
      ..writeByte(0)
      ..write(obj.latitude)
      ..writeByte(1)
      ..write(obj.longitude)
      ..writeByte(2)
      ..write(obj.timestamp)
      ..writeByte(3)
      ..write(obj.name)
      ..writeByte(4)
      ..write(obj.street)
      ..writeByte(5)
      ..write(obj.isoCountryCode)
      ..writeByte(6)
      ..write(obj.country)
      ..writeByte(7)
      ..write(obj.postalCode)
      ..writeByte(8)
      ..write(obj.administrativeArea)
      ..writeByte(9)
      ..write(obj.subAdministrativeArea)
      ..writeByte(10)
      ..write(obj.locality)
      ..writeByte(11)
      ..write(obj.subLocality)
      ..writeByte(12)
      ..write(obj.thoroughfare)
      ..writeByte(13)
      ..write(obj.subThoroughfare);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CachedPlacemarkAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
