//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of roamify.api;

class BulkRefundResult {
  /// Returns a new [BulkRefundResult] instance.
  BulkRefundResult({
    this.index,
    this.iccid,
    this.esimId,
    this.status,
    this.refund,
    this.error,
    this.duplicateOf,
  });

  /// Position of the entry in the request.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? index;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? iccid;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? esimId;

  /// `CREATED`, `FAILED` or `DUPLICATE`.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? status;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  RefundRequest? refund;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  BulkRefundError? error;

  /// For `DUPLICATE`: the index of the entry that was kept.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? duplicateOf;

  @override
  bool operator ==(Object other) => identical(this, other) || other is BulkRefundResult &&
    other.index == index &&
    other.iccid == iccid &&
    other.esimId == esimId &&
    other.status == status &&
    other.refund == refund &&
    other.error == error &&
    other.duplicateOf == duplicateOf;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (index == null ? 0 : index!.hashCode) +
    (iccid == null ? 0 : iccid!.hashCode) +
    (esimId == null ? 0 : esimId!.hashCode) +
    (status == null ? 0 : status!.hashCode) +
    (refund == null ? 0 : refund!.hashCode) +
    (error == null ? 0 : error!.hashCode) +
    (duplicateOf == null ? 0 : duplicateOf!.hashCode);

  @override
  String toString() => 'BulkRefundResult[index=$index, iccid=$iccid, esimId=$esimId, status=$status, refund=$refund, error=$error, duplicateOf=$duplicateOf]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.index != null) {
      json[r'index'] = this.index;
    } else {
      json[r'index'] = null;
    }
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
    if (this.status != null) {
      json[r'status'] = this.status;
    } else {
      json[r'status'] = null;
    }
    if (this.refund != null) {
      json[r'refund'] = this.refund;
    } else {
      json[r'refund'] = null;
    }
    if (this.error != null) {
      json[r'error'] = this.error;
    } else {
      json[r'error'] = null;
    }
    if (this.duplicateOf != null) {
      json[r'duplicateOf'] = this.duplicateOf;
    } else {
      json[r'duplicateOf'] = null;
    }
    return json;
  }

  /// Returns a new [BulkRefundResult] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static BulkRefundResult? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "BulkRefundResult[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "BulkRefundResult[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return BulkRefundResult(
        index: mapValueOfType<int>(json, r'index'),
        iccid: mapValueOfType<String>(json, r'iccid'),
        esimId: mapValueOfType<String>(json, r'esimId'),
        status: mapValueOfType<String>(json, r'status'),
        refund: RefundRequest.fromJson(json[r'refund']),
        error: BulkRefundError.fromJson(json[r'error']),
        duplicateOf: mapValueOfType<int>(json, r'duplicateOf'),
      );
    }
    return null;
  }

  static List<BulkRefundResult> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <BulkRefundResult>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = BulkRefundResult.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, BulkRefundResult> mapFromJson(dynamic json) {
    final map = <String, BulkRefundResult>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = BulkRefundResult.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of BulkRefundResult-objects as value to a dart map
  static Map<String, List<BulkRefundResult>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<BulkRefundResult>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = BulkRefundResult.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

