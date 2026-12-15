//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of roamify.api;

class InsuranceInsurer {
  /// Returns a new [InsuranceInsurer] instance.
  InsuranceInsurer({
    required this.firstName,
    required this.lastName,
    required this.nationality,
    this.dateOfBirth,
    this.idNumber,
    this.passportNumber,
  });

  /// The traveller's first name.
  String firstName;

  /// The traveller's last name.
  String lastName;

  /// The traveller's nationality.
  String nationality;

  /// The traveller's date of birth in `DD/MM/YYYY` format. Must be in the past, and no more than 120 years ago. Required when the package's `requirements.dateOfBirth` is `true`.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? dateOfBirth;

  /// The traveller's identification number, 5 to 20 alphanumeric characters. Required when `requirements.idNumber` is `true`.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? idNumber;

  /// The traveller's passport number, 5 to 20 alphanumeric characters. Required when `requirements.passportNumber` is `true`.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? passportNumber;

  @override
  bool operator ==(Object other) => identical(this, other) || other is InsuranceInsurer &&
    other.firstName == firstName &&
    other.lastName == lastName &&
    other.nationality == nationality &&
    other.dateOfBirth == dateOfBirth &&
    other.idNumber == idNumber &&
    other.passportNumber == passportNumber;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (firstName.hashCode) +
    (lastName.hashCode) +
    (nationality.hashCode) +
    (dateOfBirth == null ? 0 : dateOfBirth!.hashCode) +
    (idNumber == null ? 0 : idNumber!.hashCode) +
    (passportNumber == null ? 0 : passportNumber!.hashCode);

  @override
  String toString() => 'InsuranceInsurer[firstName=$firstName, lastName=$lastName, nationality=$nationality, dateOfBirth=$dateOfBirth, idNumber=$idNumber, passportNumber=$passportNumber]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'firstName'] = this.firstName;
      json[r'lastName'] = this.lastName;
      json[r'nationality'] = this.nationality;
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

  /// Returns a new [InsuranceInsurer] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static InsuranceInsurer? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "InsuranceInsurer[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "InsuranceInsurer[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return InsuranceInsurer(
        firstName: mapValueOfType<String>(json, r'firstName')!,
        lastName: mapValueOfType<String>(json, r'lastName')!,
        nationality: mapValueOfType<String>(json, r'nationality')!,
        dateOfBirth: mapValueOfType<String>(json, r'dateOfBirth'),
        idNumber: mapValueOfType<String>(json, r'idNumber'),
        passportNumber: mapValueOfType<String>(json, r'passportNumber'),
      );
    }
    return null;
  }

  static List<InsuranceInsurer> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <InsuranceInsurer>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = InsuranceInsurer.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, InsuranceInsurer> mapFromJson(dynamic json) {
    final map = <String, InsuranceInsurer>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = InsuranceInsurer.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of InsuranceInsurer-objects as value to a dart map
  static Map<String, List<InsuranceInsurer>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<InsuranceInsurer>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = InsuranceInsurer.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'firstName',
    'lastName',
    'nationality',
  };
}

