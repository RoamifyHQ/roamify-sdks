//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of roamify.api;

class CreateRefundRequest {
  /// Returns a new [CreateRefundRequest] instance.
  CreateRefundRequest({
    required this.productType,
    this.iccid,
    this.esimId,
    required this.reason,
    this.notes,
  });

  /// What is refunded. Only `esim` is supported (anything else answers `422`).
  String productType;

  /// Use `iccid` for an eSIM that was redeemed. Provide exactly one of `iccid` or `esimId`.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? iccid;

  /// Use `esimId` for an eSIM that has no ICCID yet, such as a bundle that was never assigned. Provide exactly one of `iccid` or `esimId`.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? esimId;

  RefundReason reason;

  /// Up to 1000 characters. Required, at least 10 characters, when `reason` is `OTHER`.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? notes;

  @override
  bool operator ==(Object other) => identical(this, other) || other is CreateRefundRequest &&
    other.productType == productType &&
    other.iccid == iccid &&
    other.esimId == esimId &&
    other.reason == reason &&
    other.notes == notes;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (productType.hashCode) +
    (iccid == null ? 0 : iccid!.hashCode) +
    (esimId == null ? 0 : esimId!.hashCode) +
    (reason.hashCode) +
    (notes == null ? 0 : notes!.hashCode);

  @override
  String toString() => 'CreateRefundRequest[productType=$productType, iccid=$iccid, esimId=$esimId, reason=$reason, notes=$notes]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'productType'] = this.productType;
    if (this.iccid != null) {
      json[r'iccid'] = this.iccid;
    } else {
      json[r'iccid'] = null;
    }
    if (this.esimId != null) {
      json[r'esimId'] = this.esimId;
    } else {
      json[r'esimId'] = null;
    }
      json[r'reason'] = this.reason;
    if (this.notes != null) {
      json[r'notes'] = this.notes;
    } else {
      json[r'notes'] = null;
    }
    return json;
  }

  /// Returns a new [CreateRefundRequest] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static CreateRefundRequest? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "CreateRefundRequest[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "CreateRefundRequest[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return CreateRefundRequest(
        productType: mapValueOfType<String>(json, r'productType')!,
        iccid: mapValueOfType<String>(json, r'iccid'),
        esimId: mapValueOfType<String>(json, r'esimId'),
        reason: RefundReason.fromJson(json[r'reason'])!,
        notes: mapValueOfType<String>(json, r'notes'),
      );
    }
    return null;
  }

  static List<CreateRefundRequest> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <CreateRefundRequest>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = CreateRefundRequest.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, CreateRefundRequest> mapFromJson(dynamic json) {
    final map = <String, CreateRefundRequest>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = CreateRefundRequest.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of CreateRefundRequest-objects as value to a dart map
  static Map<String, List<CreateRefundRequest>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<CreateRefundRequest>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = CreateRefundRequest.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'productType',
    'reason',
  };
}

