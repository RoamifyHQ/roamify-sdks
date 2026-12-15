//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of roamify.api;

class CompatibleDevice {
  /// Returns a new [CompatibleDevice] instance.
  CompatibleDevice({
    this.model,
    this.deviceType,
    this.os,
    this.brand,
    this.name,
  });

  String? model;

  String? deviceType;

  String? os;

  String? brand;

  String? name;

  @override
  bool operator ==(Object other) => identical(this, other) || other is CompatibleDevice &&
    other.model == model &&
    other.deviceType == deviceType &&
    other.os == os &&
    other.brand == brand &&
    other.name == name;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (model == null ? 0 : model!.hashCode) +
    (deviceType == null ? 0 : deviceType!.hashCode) +
    (os == null ? 0 : os!.hashCode) +
    (brand == null ? 0 : brand!.hashCode) +
    (name == null ? 0 : name!.hashCode);

  @override
  String toString() => 'CompatibleDevice[model=$model, deviceType=$deviceType, os=$os, brand=$brand, name=$name]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.model != null) {
      json[r'model'] = this.model;
    } else {
      json[r'model'] = null;
    }
    if (this.deviceType != null) {
      json[r'deviceType'] = this.deviceType;
    } else {
      json[r'deviceType'] = null;
    }
    if (this.os != null) {
      json[r'os'] = this.os;
    } else {
      json[r'os'] = null;
    }
    if (this.brand != null) {
      json[r'brand'] = this.brand;
    } else {
      json[r'brand'] = null;
    }
    if (this.name != null) {
      json[r'name'] = this.name;
    } else {
      json[r'name'] = null;
    }
    return json;
  }

  /// Returns a new [CompatibleDevice] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static CompatibleDevice? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "CompatibleDevice[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "CompatibleDevice[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return CompatibleDevice(
        model: mapValueOfType<String>(json, r'model'),
        deviceType: mapValueOfType<String>(json, r'deviceType'),
        os: mapValueOfType<String>(json, r'os'),
        brand: mapValueOfType<String>(json, r'brand'),
        name: mapValueOfType<String>(json, r'name'),
      );
    }
    return null;
  }

  static List<CompatibleDevice> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <CompatibleDevice>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = CompatibleDevice.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, CompatibleDevice> mapFromJson(dynamic json) {
    final map = <String, CompatibleDevice>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = CompatibleDevice.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of CompatibleDevice-objects as value to a dart map
  static Map<String, List<CompatibleDevice>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<CompatibleDevice>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = CompatibleDevice.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

