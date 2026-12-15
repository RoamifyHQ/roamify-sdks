//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of roamify.api;

class BulkRefundData {
  /// Returns a new [BulkRefundData] instance.
  BulkRefundData({
    this.summary,
    this.results = const [],
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  BulkRefundSummary? summary;

  List<BulkRefundResult> results;

  @override
  bool operator ==(Object other) => identical(this, other) || other is BulkRefundData &&
    other.summary == summary &&
    _deepEquality.equals(other.results, results);

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (summary == null ? 0 : summary!.hashCode) +
    (results.hashCode);

  @override
  String toString() => 'BulkRefundData[summary=$summary, results=$results]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.summary != null) {
      json[r'summary'] = this.summary;
    } else {
      json[r'summary'] = null;
    }
      json[r'results'] = this.results;
    return json;
  }

  /// Returns a new [BulkRefundData] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static BulkRefundData? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "BulkRefundData[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "BulkRefundData[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return BulkRefundData(
        summary: BulkRefundSummary.fromJson(json[r'summary']),
        results: BulkRefundResult.listFromJson(json[r'results']),
      );
    }
    return null;
  }

  static List<BulkRefundData> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <BulkRefundData>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = BulkRefundData.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, BulkRefundData> mapFromJson(dynamic json) {
    final map = <String, BulkRefundData>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = BulkRefundData.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of BulkRefundData-objects as value to a dart map
  static Map<String, List<BulkRefundData>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<BulkRefundData>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = BulkRefundData.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

