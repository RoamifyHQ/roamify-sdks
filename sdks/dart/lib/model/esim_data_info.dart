//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of roamify.api;

class EsimDataInfo {
  /// Returns a new [EsimDataInfo] instance.
  EsimDataInfo({
    this.isUnlimited,
  });

  bool? isUnlimited;

  @override
  bool operator ==(Object other) => identical(this, other) || other is EsimDataInfo &&
    other.isUnlimited == isUnlimited;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (isUnlimited == null ? 0 : isUnlimited!.hashCode);

  @override
  String toString() => 'EsimDataInfo[isUnlimited=$isUnlimited]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.isUnlimited != null) {
      json[r'isUnlimited'] = this.isUnlimited;
    } else {
      json[r'isUnlimited'] = null;
    }
    return json;
  }

  /// Returns a new [EsimDataInfo] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EsimDataInfo? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "EsimDataInfo[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "EsimDataInfo[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EsimDataInfo(
        isUnlimited: mapValueOfType<bool>(json, r'isUnlimited'),
      );
    }
    return null;
  }

  static List<EsimDataInfo> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <EsimDataInfo>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EsimDataInfo.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EsimDataInfo> mapFromJson(dynamic json) {
    final map = <String, EsimDataInfo>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EsimDataInfo.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EsimDataInfo-objects as value to a dart map
  static Map<String, List<EsimDataInfo>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<EsimDataInfo>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EsimDataInfo.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

