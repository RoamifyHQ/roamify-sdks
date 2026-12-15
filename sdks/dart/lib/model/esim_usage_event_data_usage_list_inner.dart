//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of roamify.api;

class EsimUsageEventDataUsageListInner {
  /// Returns a new [EsimUsageEventDataUsageListInner] instance.
  EsimUsageEventDataUsageListInner({
    this.date,
    this.dataUsed,
    this.location,
  });

  /// The date of the usage record in ISO 8601 format (YYYY-MM-DD).
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? date;

  /// The amount of data used in megabytes (MB).
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  num? dataUsed;

  /// The location where the usage occurred.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? location;

  @override
  bool operator ==(Object other) => identical(this, other) || other is EsimUsageEventDataUsageListInner &&
    other.date == date &&
    other.dataUsed == dataUsed &&
    other.location == location;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (date == null ? 0 : date!.hashCode) +
    (dataUsed == null ? 0 : dataUsed!.hashCode) +
    (location == null ? 0 : location!.hashCode);

  @override
  String toString() => 'EsimUsageEventDataUsageListInner[date=$date, dataUsed=$dataUsed, location=$location]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.date != null) {
      json[r'date'] = this.date;
    } else {
      json[r'date'] = null;
    }
    if (this.dataUsed != null) {
      json[r'data_used'] = this.dataUsed;
    } else {
      json[r'data_used'] = null;
    }
    if (this.location != null) {
      json[r'location'] = this.location;
    } else {
      json[r'location'] = null;
    }
    return json;
  }

  /// Returns a new [EsimUsageEventDataUsageListInner] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EsimUsageEventDataUsageListInner? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "EsimUsageEventDataUsageListInner[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "EsimUsageEventDataUsageListInner[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EsimUsageEventDataUsageListInner(
        date: mapValueOfType<String>(json, r'date'),
        dataUsed: num.parse('${json[r'data_used']}'),
        location: mapValueOfType<String>(json, r'location'),
      );
    }
    return null;
  }

  static List<EsimUsageEventDataUsageListInner> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <EsimUsageEventDataUsageListInner>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EsimUsageEventDataUsageListInner.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EsimUsageEventDataUsageListInner> mapFromJson(dynamic json) {
    final map = <String, EsimUsageEventDataUsageListInner>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EsimUsageEventDataUsageListInner.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EsimUsageEventDataUsageListInner-objects as value to a dart map
  static Map<String, List<EsimUsageEventDataUsageListInner>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<EsimUsageEventDataUsageListInner>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EsimUsageEventDataUsageListInner.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

