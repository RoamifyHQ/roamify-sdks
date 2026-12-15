//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of roamify.api;

class ApplyInsuranceRequest {
  /// Returns a new [ApplyInsuranceRequest] instance.
  ApplyInsuranceRequest({
    required this.policyId,
    required this.startDate,
    required this.endDate,
    required this.mobile,
    required this.email,
    required this.insurer,
  });

  /// The ID of the reserved policy, returned by `POST /api/insurance/order`.
  String policyId;

  /// The coverage start date in `DD/MM/YYYY` format. At least 1 day in the future; coverage cannot start today.
  String startDate;

  /// The coverage end date in `DD/MM/YYYY` format. Must be strictly after `startDate` and fit within the purchased package's `day` allowance.
  String endDate;

  /// The traveller's mobile number: 8 to 15 digits, international format, no leading `+` (for example `966512345678`). Required on every apply call.
  String mobile;

  /// The traveller's email address. Required on every apply call.
  String email;

  InsuranceInsurer insurer;

  @override
  bool operator ==(Object other) => identical(this, other) || other is ApplyInsuranceRequest &&
    other.policyId == policyId &&
    other.startDate == startDate &&
    other.endDate == endDate &&
    other.mobile == mobile &&
    other.email == email &&
    other.insurer == insurer;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (policyId.hashCode) +
    (startDate.hashCode) +
    (endDate.hashCode) +
    (mobile.hashCode) +
    (email.hashCode) +
    (insurer.hashCode);

  @override
  String toString() => 'ApplyInsuranceRequest[policyId=$policyId, startDate=$startDate, endDate=$endDate, mobile=$mobile, email=$email, insurer=$insurer]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'policyId'] = this.policyId;
      json[r'startDate'] = this.startDate;
      json[r'endDate'] = this.endDate;
      json[r'mobile'] = this.mobile;
      json[r'email'] = this.email;
      json[r'insurer'] = this.insurer;
    return json;
  }

  /// Returns a new [ApplyInsuranceRequest] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static ApplyInsuranceRequest? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "ApplyInsuranceRequest[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "ApplyInsuranceRequest[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return ApplyInsuranceRequest(
        policyId: mapValueOfType<String>(json, r'policyId')!,
        startDate: mapValueOfType<String>(json, r'startDate')!,
        endDate: mapValueOfType<String>(json, r'endDate')!,
        mobile: mapValueOfType<String>(json, r'mobile')!,
        email: mapValueOfType<String>(json, r'email')!,
        insurer: InsuranceInsurer.fromJson(json[r'insurer'])!,
      );
    }
    return null;
  }

  static List<ApplyInsuranceRequest> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <ApplyInsuranceRequest>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ApplyInsuranceRequest.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, ApplyInsuranceRequest> mapFromJson(dynamic json) {
    final map = <String, ApplyInsuranceRequest>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = ApplyInsuranceRequest.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of ApplyInsuranceRequest-objects as value to a dart map
  static Map<String, List<ApplyInsuranceRequest>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<ApplyInsuranceRequest>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = ApplyInsuranceRequest.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'policyId',
    'startDate',
    'endDate',
    'mobile',
    'email',
    'insurer',
  };
}

