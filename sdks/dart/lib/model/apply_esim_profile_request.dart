//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of roamify.api;

class ApplyEsimProfileRequest {
  /// Returns a new [ApplyEsimProfileRequest] instance.
  ApplyEsimProfileRequest({
    this.esimId,
    this.referenceId,
    this.startDate,
  });

  /// Generates the profile of one eSIM. Response `data` is one eSIM.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? esimId;

  /// Generates the profiles of every eSIM of the order created with this `referenceId`. Response `data` is an array.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? referenceId;

  /// Travel start date, `YYYY-MM-DD`, at least two days after today. Required when the package's `requirements.travelDate` is `true`; ignored otherwise.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  DateTime? startDate;

  @override
  bool operator ==(Object other) => identical(this, other) || other is ApplyEsimProfileRequest &&
    other.esimId == esimId &&
    other.referenceId == referenceId &&
    other.startDate == startDate;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (esimId == null ? 0 : esimId!.hashCode) +
    (referenceId == null ? 0 : referenceId!.hashCode) +
    (startDate == null ? 0 : startDate!.hashCode);

  @override
  String toString() => 'ApplyEsimProfileRequest[esimId=$esimId, referenceId=$referenceId, startDate=$startDate]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.esimId != null) {
      json[r'esimId'] = this.esimId;
    } else {
      json[r'esimId'] = null;
    }
    if (this.referenceId != null) {
      json[r'referenceId'] = this.referenceId;
    } else {
      json[r'referenceId'] = null;
    }
    if (this.startDate != null) {
      json[r'startDate'] = _dateFormatter.format(this.startDate!.toUtc());
    } else {
      json[r'startDate'] = null;
    }
    return json;
  }

  /// Returns a new [ApplyEsimProfileRequest] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static ApplyEsimProfileRequest? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "ApplyEsimProfileRequest[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "ApplyEsimProfileRequest[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return ApplyEsimProfileRequest(
        esimId: mapValueOfType<String>(json, r'esimId'),
        referenceId: mapValueOfType<String>(json, r'referenceId'),
        startDate: mapDateTime(json, r'startDate', r''),
      );
    }
    return null;
  }

  static List<ApplyEsimProfileRequest> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <ApplyEsimProfileRequest>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ApplyEsimProfileRequest.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, ApplyEsimProfileRequest> mapFromJson(dynamic json) {
    final map = <String, ApplyEsimProfileRequest>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = ApplyEsimProfileRequest.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of ApplyEsimProfileRequest-objects as value to a dart map
  static Map<String, List<ApplyEsimProfileRequest>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<ApplyEsimProfileRequest>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = ApplyEsimProfileRequest.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

