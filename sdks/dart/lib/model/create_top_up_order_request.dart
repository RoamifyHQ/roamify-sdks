//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of roamify.api;

class CreateTopUpOrderRequest {
  /// Returns a new [CreateTopUpOrderRequest] instance.
  CreateTopUpOrderRequest({
    required this.iccid,
    required this.packageId,
    this.referenceId,
  });

  /// The ICCID of the eSIM to top up.
  String iccid;

  /// The `packageId` of a compatible top-up package (`GET /api/esim/topup/packages`).
  String packageId;

  /// Your own ID for the order. Must be unique in your account (`409` if reused).
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? referenceId;

  @override
  bool operator ==(Object other) => identical(this, other) || other is CreateTopUpOrderRequest &&
    other.iccid == iccid &&
    other.packageId == packageId &&
    other.referenceId == referenceId;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (iccid.hashCode) +
    (packageId.hashCode) +
    (referenceId == null ? 0 : referenceId!.hashCode);

  @override
  String toString() => 'CreateTopUpOrderRequest[iccid=$iccid, packageId=$packageId, referenceId=$referenceId]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'iccid'] = this.iccid;
      json[r'packageId'] = this.packageId;
    if (this.referenceId != null) {
      json[r'referenceId'] = this.referenceId;
    } else {
      json[r'referenceId'] = null;
    }
    return json;
  }

  /// Returns a new [CreateTopUpOrderRequest] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static CreateTopUpOrderRequest? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "CreateTopUpOrderRequest[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "CreateTopUpOrderRequest[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return CreateTopUpOrderRequest(
        iccid: mapValueOfType<String>(json, r'iccid')!,
        packageId: mapValueOfType<String>(json, r'packageId')!,
        referenceId: mapValueOfType<String>(json, r'referenceId'),
      );
    }
    return null;
  }

  static List<CreateTopUpOrderRequest> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <CreateTopUpOrderRequest>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = CreateTopUpOrderRequest.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, CreateTopUpOrderRequest> mapFromJson(dynamic json) {
    final map = <String, CreateTopUpOrderRequest>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = CreateTopUpOrderRequest.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of CreateTopUpOrderRequest-objects as value to a dart map
  static Map<String, List<CreateTopUpOrderRequest>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<CreateTopUpOrderRequest>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = CreateTopUpOrderRequest.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'iccid',
    'packageId',
  };
}

