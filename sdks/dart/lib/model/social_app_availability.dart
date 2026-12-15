//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of roamify.api;

class SocialAppAvailability {
  /// Returns a new [SocialAppAvailability] instance.
  SocialAppAvailability({
    this.android,
    this.ios,
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? android;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? ios;

  @override
  bool operator ==(Object other) => identical(this, other) || other is SocialAppAvailability &&
    other.android == android &&
    other.ios == ios;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (android == null ? 0 : android!.hashCode) +
    (ios == null ? 0 : ios!.hashCode);

  @override
  String toString() => 'SocialAppAvailability[android=$android, ios=$ios]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.android != null) {
      json[r'android'] = this.android;
    } else {
      json[r'android'] = null;
    }
    if (this.ios != null) {
      json[r'ios'] = this.ios;
    } else {
      json[r'ios'] = null;
    }
    return json;
  }

  /// Returns a new [SocialAppAvailability] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static SocialAppAvailability? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "SocialAppAvailability[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "SocialAppAvailability[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return SocialAppAvailability(
        android: mapValueOfType<bool>(json, r'android'),
        ios: mapValueOfType<bool>(json, r'ios'),
      );
    }
    return null;
  }

  static List<SocialAppAvailability> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <SocialAppAvailability>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = SocialAppAvailability.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, SocialAppAvailability> mapFromJson(dynamic json) {
    final map = <String, SocialAppAvailability>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = SocialAppAvailability.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of SocialAppAvailability-objects as value to a dart map
  static Map<String, List<SocialAppAvailability>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<SocialAppAvailability>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = SocialAppAvailability.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

