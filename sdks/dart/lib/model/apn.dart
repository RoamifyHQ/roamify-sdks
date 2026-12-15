//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of roamify.api;

class Apn {
  /// Returns a new [Apn] instance.
  Apn({
    this.apnAutomatic,
    this.apnName,
    this.apnUsername,
    this.apnPassword,
  });

  bool? apnAutomatic;

  String? apnName;

  String? apnUsername;

  String? apnPassword;

  @override
  bool operator ==(Object other) => identical(this, other) || other is Apn &&
    other.apnAutomatic == apnAutomatic &&
    other.apnName == apnName &&
    other.apnUsername == apnUsername &&
    other.apnPassword == apnPassword;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (apnAutomatic == null ? 0 : apnAutomatic!.hashCode) +
    (apnName == null ? 0 : apnName!.hashCode) +
    (apnUsername == null ? 0 : apnUsername!.hashCode) +
    (apnPassword == null ? 0 : apnPassword!.hashCode);

  @override
  String toString() => 'Apn[apnAutomatic=$apnAutomatic, apnName=$apnName, apnUsername=$apnUsername, apnPassword=$apnPassword]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.apnAutomatic != null) {
      json[r'apnAutomatic'] = this.apnAutomatic;
    } else {
      json[r'apnAutomatic'] = null;
    }
    if (this.apnName != null) {
      json[r'apnName'] = this.apnName;
    } else {
      json[r'apnName'] = null;
    }
    if (this.apnUsername != null) {
      json[r'apnUsername'] = this.apnUsername;
    } else {
      json[r'apnUsername'] = null;
    }
    if (this.apnPassword != null) {
      json[r'apnPassword'] = this.apnPassword;
    } else {
      json[r'apnPassword'] = null;
    }
    return json;
  }

  /// Returns a new [Apn] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static Apn? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "Apn[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "Apn[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return Apn(
        apnAutomatic: mapValueOfType<bool>(json, r'apnAutomatic'),
        apnName: mapValueOfType<String>(json, r'apnName'),
        apnUsername: mapValueOfType<String>(json, r'apnUsername'),
        apnPassword: mapValueOfType<String>(json, r'apnPassword'),
      );
    }
    return null;
  }

  static List<Apn> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <Apn>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = Apn.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, Apn> mapFromJson(dynamic json) {
    final map = <String, Apn>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = Apn.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of Apn-objects as value to a dart map
  static Map<String, List<Apn>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<Apn>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = Apn.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

