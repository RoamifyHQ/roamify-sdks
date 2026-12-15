//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of roamify.api;

class InsurancePolicyDocument {
  /// Returns a new [InsurancePolicyDocument] instance.
  InsurancePolicyDocument({
    this.policyNo,
    this.policyIssuanceDate,
    this.policyLink,
  });

  /// The provider's policy number.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? policyNo;

  /// The date the provider issued the policy.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? policyIssuanceDate;

  /// A link to the policy document. Pass this to your customer.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? policyLink;

  @override
  bool operator ==(Object other) => identical(this, other) || other is InsurancePolicyDocument &&
    other.policyNo == policyNo &&
    other.policyIssuanceDate == policyIssuanceDate &&
    other.policyLink == policyLink;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (policyNo == null ? 0 : policyNo!.hashCode) +
    (policyIssuanceDate == null ? 0 : policyIssuanceDate!.hashCode) +
    (policyLink == null ? 0 : policyLink!.hashCode);

  @override
  String toString() => 'InsurancePolicyDocument[policyNo=$policyNo, policyIssuanceDate=$policyIssuanceDate, policyLink=$policyLink]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.policyNo != null) {
      json[r'policyNo'] = this.policyNo;
    } else {
      json[r'policyNo'] = null;
    }
    if (this.policyIssuanceDate != null) {
      json[r'policyIssuanceDate'] = this.policyIssuanceDate;
    } else {
      json[r'policyIssuanceDate'] = null;
    }
    if (this.policyLink != null) {
      json[r'policyLink'] = this.policyLink;
    } else {
      json[r'policyLink'] = null;
    }
    return json;
  }

  /// Returns a new [InsurancePolicyDocument] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static InsurancePolicyDocument? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "InsurancePolicyDocument[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "InsurancePolicyDocument[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return InsurancePolicyDocument(
        policyNo: mapValueOfType<String>(json, r'policyNo'),
        policyIssuanceDate: mapValueOfType<String>(json, r'policyIssuanceDate'),
        policyLink: mapValueOfType<String>(json, r'policyLink'),
      );
    }
    return null;
  }

  static List<InsurancePolicyDocument> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <InsurancePolicyDocument>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = InsurancePolicyDocument.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, InsurancePolicyDocument> mapFromJson(dynamic json) {
    final map = <String, InsurancePolicyDocument>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = InsurancePolicyDocument.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of InsurancePolicyDocument-objects as value to a dart map
  static Map<String, List<InsurancePolicyDocument>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<InsurancePolicyDocument>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = InsurancePolicyDocument.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

