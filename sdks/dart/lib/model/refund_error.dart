//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of roamify.api;

class RefundError {
  /// Returns a new [RefundError] instance.
  RefundError({
    this.message,
    this.status,
    this.code,
    this.refundId,
    this.reasons = const [],
    this.error,
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? message;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? status;

  /// Error code; branch on it. Known values: `INVALID_PARAMETER`, `REFUND_INVALID_REASON`, `REFUND_NOTES_REQUIRED`, `ESIM_NOT_FOUND`, `REFUND_REQUEST_NOT_FOUND`, `REFUND_REQUEST_ALREADY_EXISTS`, `REFUND_INVALID_STATUS`, `REFUND_NOT_ELIGIBLE`, `REFUND_PRODUCT_TYPE_NOT_SUPPORTED`, `REFUND_CREATE_FAILED`, `REFUND_GET_FAILED`, `REFUND_CANCEL_FAILED`, `REFUND_SERVICE_NOT_CONFIGURED`, `UNAUTHORIZED`, `API_KEY_NOT_FOUND`, `API_KEY_FORBIDDEN`, `API_KEY_USAGE_EXCEEDED`. Other upstream codes the API knows can also pass through, so treat unknown values as errors of the HTTP status.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? code;

  /// The already-open request. Only with `REFUND_REQUEST_ALREADY_EXISTS`.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? refundId;

  /// Why the eSIM cannot be refunded. Only with `REFUND_NOT_ELIGIBLE`.
  List<RefundIssue> reasons;

  /// Only on an unexpected server error.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? error;

  @override
  bool operator ==(Object other) => identical(this, other) || other is RefundError &&
    other.message == message &&
    other.status == status &&
    other.code == code &&
    other.refundId == refundId &&
    _deepEquality.equals(other.reasons, reasons) &&
    other.error == error;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (message == null ? 0 : message!.hashCode) +
    (status == null ? 0 : status!.hashCode) +
    (code == null ? 0 : code!.hashCode) +
    (refundId == null ? 0 : refundId!.hashCode) +
    (reasons.hashCode) +
    (error == null ? 0 : error!.hashCode);

  @override
  String toString() => 'RefundError[message=$message, status=$status, code=$code, refundId=$refundId, reasons=$reasons, error=$error]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.message != null) {
      json[r'message'] = this.message;
    } else {
      json[r'message'] = null;
    }
    if (this.status != null) {
      json[r'status'] = this.status;
    } else {
      json[r'status'] = null;
    }
    if (this.code != null) {
      json[r'code'] = this.code;
    } else {
      json[r'code'] = null;
    }
    if (this.refundId != null) {
      json[r'refundId'] = this.refundId;
    } else {
      json[r'refundId'] = null;
    }
      json[r'reasons'] = this.reasons;
    if (this.error != null) {
      json[r'error'] = this.error;
    } else {
      json[r'error'] = null;
    }
    return json;
  }

  /// Returns a new [RefundError] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static RefundError? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "RefundError[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "RefundError[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return RefundError(
        message: mapValueOfType<String>(json, r'message'),
        status: mapValueOfType<String>(json, r'status'),
        code: mapValueOfType<String>(json, r'code'),
        refundId: mapValueOfType<String>(json, r'refundId'),
        reasons: RefundIssue.listFromJson(json[r'reasons']),
        error: mapValueOfType<String>(json, r'error'),
      );
    }
    return null;
  }

  static List<RefundError> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <RefundError>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RefundError.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, RefundError> mapFromJson(dynamic json) {
    final map = <String, RefundError>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = RefundError.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of RefundError-objects as value to a dart map
  static Map<String, List<RefundError>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<RefundError>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = RefundError.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

