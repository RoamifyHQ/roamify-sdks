//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of roamify.api;

class EsimCallInfo {
  /// Returns a new [EsimCallInfo] instance.
  EsimCallInfo({
    this.withCall,
    this.callType,
  });

  bool? withCall;

  String? callType;

  @override
  bool operator ==(Object other) => identical(this, other) || other is EsimCallInfo &&
    other.withCall == withCall &&
    other.callType == callType;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (withCall == null ? 0 : withCall!.hashCode) +
    (callType == null ? 0 : callType!.hashCode);

  @override
  String toString() => 'EsimCallInfo[withCall=$withCall, callType=$callType]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.withCall != null) {
      json[r'withCall'] = this.withCall;
    } else {
      json[r'withCall'] = null;
    }
    if (this.callType != null) {
      json[r'callType'] = this.callType;
    } else {
      json[r'callType'] = null;
    }
    return json;
  }

  /// Returns a new [EsimCallInfo] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EsimCallInfo? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "EsimCallInfo[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "EsimCallInfo[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EsimCallInfo(
        withCall: mapValueOfType<bool>(json, r'withCall'),
        callType: mapValueOfType<String>(json, r'callType'),
      );
    }
    return null;
  }

  static List<EsimCallInfo> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <EsimCallInfo>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EsimCallInfo.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EsimCallInfo> mapFromJson(dynamic json) {
    final map = <String, EsimCallInfo>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EsimCallInfo.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EsimCallInfo-objects as value to a dart map
  static Map<String, List<EsimCallInfo>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<EsimCallInfo>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EsimCallInfo.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

