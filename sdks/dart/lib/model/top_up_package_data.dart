//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of roamify.api;

class TopUpPackageData {
  /// Returns a new [TopUpPackageData] instance.
  TopUpPackageData({
    this.isUnlimited,
    this.dataAmount,
    this.dataUnit,
  });

  bool? isUnlimited;

  num? dataAmount;

  String? dataUnit;

  @override
  bool operator ==(Object other) => identical(this, other) || other is TopUpPackageData &&
    other.isUnlimited == isUnlimited &&
    other.dataAmount == dataAmount &&
    other.dataUnit == dataUnit;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (isUnlimited == null ? 0 : isUnlimited!.hashCode) +
    (dataAmount == null ? 0 : dataAmount!.hashCode) +
    (dataUnit == null ? 0 : dataUnit!.hashCode);

  @override
  String toString() => 'TopUpPackageData[isUnlimited=$isUnlimited, dataAmount=$dataAmount, dataUnit=$dataUnit]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.isUnlimited != null) {
      json[r'isUnlimited'] = this.isUnlimited;
    } else {
      json[r'isUnlimited'] = null;
    }
    if (this.dataAmount != null) {
      json[r'dataAmount'] = this.dataAmount;
    } else {
      json[r'dataAmount'] = null;
    }
    if (this.dataUnit != null) {
      json[r'dataUnit'] = this.dataUnit;
    } else {
      json[r'dataUnit'] = null;
    }
    return json;
  }

  /// Returns a new [TopUpPackageData] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static TopUpPackageData? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "TopUpPackageData[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "TopUpPackageData[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return TopUpPackageData(
        isUnlimited: mapValueOfType<bool>(json, r'isUnlimited'),
        dataAmount: json[r'dataAmount'] == null
            ? null
            : num.parse('${json[r'dataAmount']}'),
        dataUnit: mapValueOfType<String>(json, r'dataUnit'),
      );
    }
    return null;
  }

  static List<TopUpPackageData> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <TopUpPackageData>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = TopUpPackageData.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, TopUpPackageData> mapFromJson(dynamic json) {
    final map = <String, TopUpPackageData>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = TopUpPackageData.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of TopUpPackageData-objects as value to a dart map
  static Map<String, List<TopUpPackageData>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<TopUpPackageData>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = TopUpPackageData.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

