//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of roamify.api;

class EsimDataUsage {
  /// Returns a new [EsimDataUsage] instance.
  EsimDataUsage({
    this.date,
    this.usage,
    this.location,
  });

  /// Day, `YYYYMMDD`.
  String? date;

  /// Data used that day.
  num? usage;

  String? location;

  @override
  bool operator ==(Object other) => identical(this, other) || other is EsimDataUsage &&
    other.date == date &&
    other.usage == usage &&
    other.location == location;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (date == null ? 0 : date!.hashCode) +
    (usage == null ? 0 : usage!.hashCode) +
    (location == null ? 0 : location!.hashCode);

  @override
  String toString() => 'EsimDataUsage[date=$date, usage=$usage, location=$location]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.date != null) {
      json[r'date'] = this.date;
    } else {
      json[r'date'] = null;
    }
    if (this.usage != null) {
      json[r'usage'] = this.usage;
    } else {
      json[r'usage'] = null;
    }
    if (this.location != null) {
      json[r'location'] = this.location;
    } else {
      json[r'location'] = null;
    }
    return json;
  }

  /// Returns a new [EsimDataUsage] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EsimDataUsage? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "EsimDataUsage[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "EsimDataUsage[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EsimDataUsage(
        date: mapValueOfType<String>(json, r'date'),
        usage: json[r'usage'] == null
            ? null
            : num.parse('${json[r'usage']}'),
        location: mapValueOfType<String>(json, r'location'),
      );
    }
    return null;
  }

  static List<EsimDataUsage> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <EsimDataUsage>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EsimDataUsage.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EsimDataUsage> mapFromJson(dynamic json) {
    final map = <String, EsimDataUsage>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EsimDataUsage.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EsimDataUsage-objects as value to a dart map
  static Map<String, List<EsimDataUsage>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<EsimDataUsage>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EsimDataUsage.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

