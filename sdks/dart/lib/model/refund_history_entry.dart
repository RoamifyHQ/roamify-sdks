//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of roamify.api;

class RefundHistoryEntry {
  /// Returns a new [RefundHistoryEntry] instance.
  RefundHistoryEntry({
    this.status,
    this.at,
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? status;

  /// Unix seconds.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  num? at;

  @override
  bool operator ==(Object other) => identical(this, other) || other is RefundHistoryEntry &&
    other.status == status &&
    other.at == at;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (status == null ? 0 : status!.hashCode) +
    (at == null ? 0 : at!.hashCode);

  @override
  String toString() => 'RefundHistoryEntry[status=$status, at=$at]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.status != null) {
      json[r'status'] = this.status;
    } else {
      json[r'status'] = null;
    }
    if (this.at != null) {
      json[r'at'] = this.at;
    } else {
      json[r'at'] = null;
    }
    return json;
  }

  /// Returns a new [RefundHistoryEntry] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static RefundHistoryEntry? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "RefundHistoryEntry[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "RefundHistoryEntry[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return RefundHistoryEntry(
        status: mapValueOfType<String>(json, r'status'),
        at: num.parse('${json[r'at']}'),
      );
    }
    return null;
  }

  static List<RefundHistoryEntry> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <RefundHistoryEntry>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RefundHistoryEntry.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, RefundHistoryEntry> mapFromJson(dynamic json) {
    final map = <String, RefundHistoryEntry>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = RefundHistoryEntry.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of RefundHistoryEntry-objects as value to a dart map
  static Map<String, List<RefundHistoryEntry>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<RefundHistoryEntry>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = RefundHistoryEntry.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

