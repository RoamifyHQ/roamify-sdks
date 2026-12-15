//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of roamify.api;

class EsimSmsInfo {
  /// Returns a new [EsimSmsInfo] instance.
  EsimSmsInfo({
    this.withSMS,
    this.smsType,
  });

  bool? withSMS;

  String? smsType;

  @override
  bool operator ==(Object other) => identical(this, other) || other is EsimSmsInfo &&
    other.withSMS == withSMS &&
    other.smsType == smsType;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (withSMS == null ? 0 : withSMS!.hashCode) +
    (smsType == null ? 0 : smsType!.hashCode);

  @override
  String toString() => 'EsimSmsInfo[withSMS=$withSMS, smsType=$smsType]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.withSMS != null) {
      json[r'withSMS'] = this.withSMS;
    } else {
      json[r'withSMS'] = null;
    }
    if (this.smsType != null) {
      json[r'smsType'] = this.smsType;
    } else {
      json[r'smsType'] = null;
    }
    return json;
  }

  /// Returns a new [EsimSmsInfo] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EsimSmsInfo? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "EsimSmsInfo[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "EsimSmsInfo[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EsimSmsInfo(
        withSMS: mapValueOfType<bool>(json, r'withSMS'),
        smsType: mapValueOfType<String>(json, r'smsType'),
      );
    }
    return null;
  }

  static List<EsimSmsInfo> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <EsimSmsInfo>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EsimSmsInfo.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EsimSmsInfo> mapFromJson(dynamic json) {
    final map = <String, EsimSmsInfo>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EsimSmsInfo.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EsimSmsInfo-objects as value to a dart map
  static Map<String, List<EsimSmsInfo>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<EsimSmsInfo>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EsimSmsInfo.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

