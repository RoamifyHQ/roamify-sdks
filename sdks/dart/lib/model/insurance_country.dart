//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of roamify.api;

class InsuranceCountry {
  /// Returns a new [InsuranceCountry] instance.
  InsuranceCountry({
    this.code,
    this.name,
    this.slug,
    this.geography,
  });

  /// The ISO country code. Use this as `countryCode` on `/api/insurance/packages`.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? code;

  /// The full country name. Use this as `country` on `/api/insurance/packages`.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? name;

  /// The URL-friendly form of the country name.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? slug;

  /// `local`, `regional` or `global`.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? geography;

  @override
  bool operator ==(Object other) => identical(this, other) || other is InsuranceCountry &&
    other.code == code &&
    other.name == name &&
    other.slug == slug &&
    other.geography == geography;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (code == null ? 0 : code!.hashCode) +
    (name == null ? 0 : name!.hashCode) +
    (slug == null ? 0 : slug!.hashCode) +
    (geography == null ? 0 : geography!.hashCode);

  @override
  String toString() => 'InsuranceCountry[code=$code, name=$name, slug=$slug, geography=$geography]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.code != null) {
      json[r'code'] = this.code;
    } else {
      json[r'code'] = null;
    }
    if (this.name != null) {
      json[r'name'] = this.name;
    } else {
      json[r'name'] = null;
    }
    if (this.slug != null) {
      json[r'slug'] = this.slug;
    } else {
      json[r'slug'] = null;
    }
    if (this.geography != null) {
      json[r'geography'] = this.geography;
    } else {
      json[r'geography'] = null;
    }
    return json;
  }

  /// Returns a new [InsuranceCountry] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static InsuranceCountry? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "InsuranceCountry[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "InsuranceCountry[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return InsuranceCountry(
        code: mapValueOfType<String>(json, r'code'),
        name: mapValueOfType<String>(json, r'name'),
        slug: mapValueOfType<String>(json, r'slug'),
        geography: mapValueOfType<String>(json, r'geography'),
      );
    }
    return null;
  }

  static List<InsuranceCountry> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <InsuranceCountry>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = InsuranceCountry.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, InsuranceCountry> mapFromJson(dynamic json) {
    final map = <String, InsuranceCountry>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = InsuranceCountry.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of InsuranceCountry-objects as value to a dart map
  static Map<String, List<InsuranceCountry>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<InsuranceCountry>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = InsuranceCountry.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

