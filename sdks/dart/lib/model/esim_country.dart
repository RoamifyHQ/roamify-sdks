//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of roamify.api;

class EsimCountry {
  /// Returns a new [EsimCountry] instance.
  EsimCountry({
    this.code,
    this.name,
    this.geography,
  });

  /// Country or region code. Use it as `countryCode` on `GET /api/esim/packages`.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? code;

  /// Country or region name. Use it as `country` on `GET /api/esim/packages`.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? name;

  /// Geography scope of the entry.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? geography;

  @override
  bool operator ==(Object other) => identical(this, other) || other is EsimCountry &&
    other.code == code &&
    other.name == name &&
    other.geography == geography;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (code == null ? 0 : code!.hashCode) +
    (name == null ? 0 : name!.hashCode) +
    (geography == null ? 0 : geography!.hashCode);

  @override
  String toString() => 'EsimCountry[code=$code, name=$name, geography=$geography]';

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
    if (this.geography != null) {
      json[r'geography'] = this.geography;
    } else {
      json[r'geography'] = null;
    }
    return json;
  }

  /// Returns a new [EsimCountry] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EsimCountry? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "EsimCountry[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "EsimCountry[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EsimCountry(
        code: mapValueOfType<String>(json, r'code'),
        name: mapValueOfType<String>(json, r'name'),
        geography: mapValueOfType<String>(json, r'geography'),
      );
    }
    return null;
  }

  static List<EsimCountry> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <EsimCountry>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EsimCountry.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EsimCountry> mapFromJson(dynamic json) {
    final map = <String, EsimCountry>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EsimCountry.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EsimCountry-objects as value to a dart map
  static Map<String, List<EsimCountry>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<EsimCountry>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EsimCountry.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

