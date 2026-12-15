//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of roamify.api;

class InsuranceCountriesData {
  /// Returns a new [InsuranceCountriesData] instance.
  InsuranceCountriesData({
    this.countries = const [],
  });

  List<InsuranceCountry> countries;

  @override
  bool operator ==(Object other) => identical(this, other) || other is InsuranceCountriesData &&
    _deepEquality.equals(other.countries, countries);

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (countries.hashCode);

  @override
  String toString() => 'InsuranceCountriesData[countries=$countries]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'countries'] = this.countries;
    return json;
  }

  /// Returns a new [InsuranceCountriesData] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static InsuranceCountriesData? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "InsuranceCountriesData[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "InsuranceCountriesData[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return InsuranceCountriesData(
        countries: InsuranceCountry.listFromJson(json[r'countries']),
      );
    }
    return null;
  }

  static List<InsuranceCountriesData> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <InsuranceCountriesData>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = InsuranceCountriesData.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, InsuranceCountriesData> mapFromJson(dynamic json) {
    final map = <String, InsuranceCountriesData>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = InsuranceCountriesData.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of InsuranceCountriesData-objects as value to a dart map
  static Map<String, List<InsuranceCountriesData>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<InsuranceCountriesData>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = InsuranceCountriesData.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

