//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of roamify.api;

class InsurancePackagesData {
  /// Returns a new [InsurancePackagesData] instance.
  InsurancePackagesData({
    this.packages = const [],
  });

  List<InsuranceProduct> packages;

  @override
  bool operator ==(Object other) => identical(this, other) || other is InsurancePackagesData &&
    _deepEquality.equals(other.packages, packages);

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (packages.hashCode);

  @override
  String toString() => 'InsurancePackagesData[packages=$packages]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'packages'] = this.packages;
    return json;
  }

  /// Returns a new [InsurancePackagesData] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static InsurancePackagesData? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "InsurancePackagesData[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "InsurancePackagesData[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return InsurancePackagesData(
        packages: InsuranceProduct.listFromJson(json[r'packages']),
      );
    }
    return null;
  }

  static List<InsurancePackagesData> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <InsurancePackagesData>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = InsurancePackagesData.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, InsurancePackagesData> mapFromJson(dynamic json) {
    final map = <String, InsurancePackagesData>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = InsurancePackagesData.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of InsurancePackagesData-objects as value to a dart map
  static Map<String, List<InsurancePackagesData>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<InsurancePackagesData>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = InsurancePackagesData.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

