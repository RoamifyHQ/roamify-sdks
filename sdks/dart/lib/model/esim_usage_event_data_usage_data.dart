//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of roamify.api;

class EsimUsageEventDataUsageData {
  /// Returns a new [EsimUsageEventDataUsageData] instance.
  EsimUsageEventDataUsageData({
    this.isUnlimited,
    this.allowedData,
    this.remainingData,
    this.allowedSms,
    this.remainingSms,
    this.allowedVoice,
    this.remainingVoice,
  });

  /// Whether the data allocation is unlimited.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? isUnlimited;

  /// The total data allocation in megabytes (MB).
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  num? allowedData;

  /// The remaining data allocation in megabytes (MB).
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  num? remainingData;

  /// The total SMS allocation.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  num? allowedSms;

  /// The remaining SMS allocation.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  num? remainingSms;

  /// The total voice allocation in minutes.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  num? allowedVoice;

  /// The remaining voice allocation in minutes.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  num? remainingVoice;

  @override
  bool operator ==(Object other) => identical(this, other) || other is EsimUsageEventDataUsageData &&
    other.isUnlimited == isUnlimited &&
    other.allowedData == allowedData &&
    other.remainingData == remainingData &&
    other.allowedSms == allowedSms &&
    other.remainingSms == remainingSms &&
    other.allowedVoice == allowedVoice &&
    other.remainingVoice == remainingVoice;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (isUnlimited == null ? 0 : isUnlimited!.hashCode) +
    (allowedData == null ? 0 : allowedData!.hashCode) +
    (remainingData == null ? 0 : remainingData!.hashCode) +
    (allowedSms == null ? 0 : allowedSms!.hashCode) +
    (remainingSms == null ? 0 : remainingSms!.hashCode) +
    (allowedVoice == null ? 0 : allowedVoice!.hashCode) +
    (remainingVoice == null ? 0 : remainingVoice!.hashCode);

  @override
  String toString() => 'EsimUsageEventDataUsageData[isUnlimited=$isUnlimited, allowedData=$allowedData, remainingData=$remainingData, allowedSms=$allowedSms, remainingSms=$remainingSms, allowedVoice=$allowedVoice, remainingVoice=$remainingVoice]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.isUnlimited != null) {
      json[r'isUnlimited'] = this.isUnlimited;
    } else {
      json[r'isUnlimited'] = null;
    }
    if (this.allowedData != null) {
      json[r'allowed_data'] = this.allowedData;
    } else {
      json[r'allowed_data'] = null;
    }
    if (this.remainingData != null) {
      json[r'remaining_data'] = this.remainingData;
    } else {
      json[r'remaining_data'] = null;
    }
    if (this.allowedSms != null) {
      json[r'allowed_sms'] = this.allowedSms;
    } else {
      json[r'allowed_sms'] = null;
    }
    if (this.remainingSms != null) {
      json[r'remaining_sms'] = this.remainingSms;
    } else {
      json[r'remaining_sms'] = null;
    }
    if (this.allowedVoice != null) {
      json[r'allowed_voice'] = this.allowedVoice;
    } else {
      json[r'allowed_voice'] = null;
    }
    if (this.remainingVoice != null) {
      json[r'remaining_voice'] = this.remainingVoice;
    } else {
      json[r'remaining_voice'] = null;
    }
    return json;
  }

  /// Returns a new [EsimUsageEventDataUsageData] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EsimUsageEventDataUsageData? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "EsimUsageEventDataUsageData[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "EsimUsageEventDataUsageData[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EsimUsageEventDataUsageData(
        isUnlimited: mapValueOfType<bool>(json, r'isUnlimited'),
        allowedData: num.parse('${json[r'allowed_data']}'),
        remainingData: num.parse('${json[r'remaining_data']}'),
        allowedSms: num.parse('${json[r'allowed_sms']}'),
        remainingSms: num.parse('${json[r'remaining_sms']}'),
        allowedVoice: num.parse('${json[r'allowed_voice']}'),
        remainingVoice: num.parse('${json[r'remaining_voice']}'),
      );
    }
    return null;
  }

  static List<EsimUsageEventDataUsageData> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <EsimUsageEventDataUsageData>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EsimUsageEventDataUsageData.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EsimUsageEventDataUsageData> mapFromJson(dynamic json) {
    final map = <String, EsimUsageEventDataUsageData>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EsimUsageEventDataUsageData.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EsimUsageEventDataUsageData-objects as value to a dart map
  static Map<String, List<EsimUsageEventDataUsageData>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<EsimUsageEventDataUsageData>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EsimUsageEventDataUsageData.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

