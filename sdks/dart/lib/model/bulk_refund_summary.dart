//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of roamify.api;

class BulkRefundSummary {
  /// Returns a new [BulkRefundSummary] instance.
  BulkRefundSummary({
    this.requested,
    this.created,
    this.failed,
    this.duplicates,
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? requested;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? created;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? failed;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? duplicates;

  @override
  bool operator ==(Object other) => identical(this, other) || other is BulkRefundSummary &&
    other.requested == requested &&
    other.created == created &&
    other.failed == failed &&
    other.duplicates == duplicates;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (requested == null ? 0 : requested!.hashCode) +
    (created == null ? 0 : created!.hashCode) +
    (failed == null ? 0 : failed!.hashCode) +
    (duplicates == null ? 0 : duplicates!.hashCode);

  @override
  String toString() => 'BulkRefundSummary[requested=$requested, created=$created, failed=$failed, duplicates=$duplicates]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.requested != null) {
      json[r'requested'] = this.requested;
    } else {
      json[r'requested'] = null;
    }
    if (this.created != null) {
      json[r'created'] = this.created;
    } else {
      json[r'created'] = null;
    }
    if (this.failed != null) {
      json[r'failed'] = this.failed;
    } else {
      json[r'failed'] = null;
    }
    if (this.duplicates != null) {
      json[r'duplicates'] = this.duplicates;
    } else {
      json[r'duplicates'] = null;
    }
    return json;
  }

  /// Returns a new [BulkRefundSummary] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static BulkRefundSummary? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "BulkRefundSummary[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "BulkRefundSummary[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return BulkRefundSummary(
        requested: mapValueOfType<int>(json, r'requested'),
        created: mapValueOfType<int>(json, r'created'),
        failed: mapValueOfType<int>(json, r'failed'),
        duplicates: mapValueOfType<int>(json, r'duplicates'),
      );
    }
    return null;
  }

  static List<BulkRefundSummary> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <BulkRefundSummary>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = BulkRefundSummary.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, BulkRefundSummary> mapFromJson(dynamic json) {
    final map = <String, BulkRefundSummary>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = BulkRefundSummary.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of BulkRefundSummary-objects as value to a dart map
  static Map<String, List<BulkRefundSummary>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<BulkRefundSummary>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = BulkRefundSummary.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

