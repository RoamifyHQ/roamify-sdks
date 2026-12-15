//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of roamify.api;

class EsimPackagesData {
  /// Returns a new [EsimPackagesData] instance.
  EsimPackagesData({
    this.packages = const [],
  });

  List<EsimCountryPackages> packages;

  @override
  bool operator ==(Object other) => identical(this, other) || other is EsimPackagesData &&
    _deepEquality.equals(other.packages, packages);

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (packages.hashCode);

  @override
  String toString() => 'EsimPackagesData[packages=$packages]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'packages'] = this.packages;
    return json;
  }

  /// Returns a new [EsimPackagesData] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EsimPackagesData? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "EsimPackagesData[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "EsimPackagesData[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EsimPackagesData(
        packages: EsimCountryPackages.listFromJson(json[r'packages']),
      );
    }
    return null;
  }

  static List<EsimPackagesData> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <EsimPackagesData>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EsimPackagesData.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EsimPackagesData> mapFromJson(dynamic json) {
    final map = <String, EsimPackagesData>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EsimPackagesData.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EsimPackagesData-objects as value to a dart map
  static Map<String, List<EsimPackagesData>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<EsimPackagesData>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EsimPackagesData.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

