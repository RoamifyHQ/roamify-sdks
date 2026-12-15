//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of roamify.api;

class BulkRefundError {
  /// Returns a new [BulkRefundError] instance.
  BulkRefundError({
    this.code,
    this.message,
    this.reasons = const [],
    this.refundId,
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? code;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? message;

  List<RefundIssue> reasons;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? refundId;

  @override
  bool operator ==(Object other) => identical(this, other) || other is BulkRefundError &&
    other.code == code &&
    other.message == message &&
    _deepEquality.equals(other.reasons, reasons) &&
    other.refundId == refundId;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (code == null ? 0 : code!.hashCode) +
    (message == null ? 0 : message!.hashCode) +
    (reasons.hashCode) +
    (refundId == null ? 0 : refundId!.hashCode);

  @override
  String toString() => 'BulkRefundError[code=$code, message=$message, reasons=$reasons, refundId=$refundId]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.code != null) {
      json[r'code'] = this.code;
    } else {
      json[r'code'] = null;
    }
    if (this.message != null) {
      json[r'message'] = this.message;
    } else {
      json[r'message'] = null;
    }
      json[r'reasons'] = this.reasons;
    if (this.refundId != null) {
      json[r'refundId'] = this.refundId;
    } else {
      json[r'refundId'] = null;
    }
    return json;
  }

  /// Returns a new [BulkRefundError] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static BulkRefundError? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "BulkRefundError[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "BulkRefundError[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return BulkRefundError(
        code: mapValueOfType<String>(json, r'code'),
        message: mapValueOfType<String>(json, r'message'),
        reasons: RefundIssue.listFromJson(json[r'reasons']),
        refundId: mapValueOfType<String>(json, r'refundId'),
      );
    }
    return null;
  }

  static List<BulkRefundError> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <BulkRefundError>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = BulkRefundError.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, BulkRefundError> mapFromJson(dynamic json) {
    final map = <String, BulkRefundError>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = BulkRefundError.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of BulkRefundError-objects as value to a dart map
  static Map<String, List<BulkRefundError>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<BulkRefundError>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = BulkRefundError.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

