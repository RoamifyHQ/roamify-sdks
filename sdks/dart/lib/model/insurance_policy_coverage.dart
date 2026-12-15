//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of roamify.api;

class InsurancePolicyCoverage {
  /// Returns a new [InsurancePolicyCoverage] instance.
  InsurancePolicyCoverage({
    this.insuredType,
    this.day,
    this.benefits = const [],
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? insuredType;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  num? day;

  List<String> benefits;

  @override
  bool operator ==(Object other) => identical(this, other) || other is InsurancePolicyCoverage &&
    other.insuredType == insuredType &&
    other.day == day &&
    _deepEquality.equals(other.benefits, benefits);

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (insuredType == null ? 0 : insuredType!.hashCode) +
    (day == null ? 0 : day!.hashCode) +
    (benefits.hashCode);

  @override
  String toString() => 'InsurancePolicyCoverage[insuredType=$insuredType, day=$day, benefits=$benefits]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.insuredType != null) {
      json[r'insuredType'] = this.insuredType;
    } else {
      json[r'insuredType'] = null;
    }
    if (this.day != null) {
      json[r'day'] = this.day;
    } else {
      json[r'day'] = null;
    }
      json[r'benefits'] = this.benefits;
    return json;
  }

  /// Returns a new [InsurancePolicyCoverage] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static InsurancePolicyCoverage? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "InsurancePolicyCoverage[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "InsurancePolicyCoverage[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return InsurancePolicyCoverage(
        insuredType: mapValueOfType<String>(json, r'insuredType'),
        day: num.parse('${json[r'day']}'),
        benefits: json[r'benefits'] is Iterable
            ? (json[r'benefits'] as Iterable).cast<String>().toList(growable: false)
            : const [],
      );
    }
    return null;
  }

  static List<InsurancePolicyCoverage> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <InsurancePolicyCoverage>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = InsurancePolicyCoverage.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, InsurancePolicyCoverage> mapFromJson(dynamic json) {
    final map = <String, InsurancePolicyCoverage>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = InsurancePolicyCoverage.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of InsurancePolicyCoverage-objects as value to a dart map
  static Map<String, List<InsurancePolicyCoverage>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<InsurancePolicyCoverage>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = InsurancePolicyCoverage.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

