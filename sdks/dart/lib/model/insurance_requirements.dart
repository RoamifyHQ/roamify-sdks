//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of roamify.api;

class InsuranceRequirements {
  /// Returns a new [InsuranceRequirements] instance.
  InsuranceRequirements({
    this.phoneNumber,
    this.dateOfBirth,
    this.idNumber,
    this.passportNumber,
  });

  /// When `true`, `mobile` must be supplied.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? phoneNumber;

  /// When `true`, `insurer.dateOfBirth` must be supplied.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? dateOfBirth;

  /// When `true`, `insurer.idNumber` must be supplied.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? idNumber;

  /// When `true`, `insurer.passportNumber` must be supplied.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? passportNumber;

  @override
  bool operator ==(Object other) => identical(this, other) || other is InsuranceRequirements &&
    other.phoneNumber == phoneNumber &&
    other.dateOfBirth == dateOfBirth &&
    other.idNumber == idNumber &&
    other.passportNumber == passportNumber;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (phoneNumber == null ? 0 : phoneNumber!.hashCode) +
    (dateOfBirth == null ? 0 : dateOfBirth!.hashCode) +
    (idNumber == null ? 0 : idNumber!.hashCode) +
    (passportNumber == null ? 0 : passportNumber!.hashCode);

  @override
  String toString() => 'InsuranceRequirements[phoneNumber=$phoneNumber, dateOfBirth=$dateOfBirth, idNumber=$idNumber, passportNumber=$passportNumber]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.phoneNumber != null) {
      json[r'phoneNumber'] = this.phoneNumber;
    } else {
      json[r'phoneNumber'] = null;
    }
    if (this.dateOfBirth != null) {
      json[r'dateOfBirth'] = this.dateOfBirth;
    } else {
      json[r'dateOfBirth'] = null;
    }
    if (this.idNumber != null) {
      json[r'idNumber'] = this.idNumber;
    } else {
      json[r'idNumber'] = null;
    }
    if (this.passportNumber != null) {
      json[r'passportNumber'] = this.passportNumber;
    } else {
      json[r'passportNumber'] = null;
    }
    return json;
  }

  /// Returns a new [InsuranceRequirements] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static InsuranceRequirements? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "InsuranceRequirements[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "InsuranceRequirements[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return InsuranceRequirements(
        phoneNumber: mapValueOfType<bool>(json, r'phoneNumber'),
        dateOfBirth: mapValueOfType<bool>(json, r'dateOfBirth'),
        idNumber: mapValueOfType<bool>(json, r'idNumber'),
        passportNumber: mapValueOfType<bool>(json, r'passportNumber'),
      );
    }
    return null;
  }

  static List<InsuranceRequirements> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <InsuranceRequirements>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = InsuranceRequirements.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, InsuranceRequirements> mapFromJson(dynamic json) {
    final map = <String, InsuranceRequirements>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = InsuranceRequirements.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of InsuranceRequirements-objects as value to a dart map
  static Map<String, List<InsuranceRequirements>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<InsuranceRequirements>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = InsuranceRequirements.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

