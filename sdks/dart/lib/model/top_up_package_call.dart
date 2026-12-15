//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of roamify.api;

class TopUpPackageCall {
  /// Returns a new [TopUpPackageCall] instance.
  TopUpPackageCall({
    this.withCall,
    this.callType,
    this.callAmount,
    this.callUnit,
  });

  bool? withCall;

  String? callType;

  num? callAmount;

  String? callUnit;

  @override
  bool operator ==(Object other) => identical(this, other) || other is TopUpPackageCall &&
    other.withCall == withCall &&
    other.callType == callType &&
    other.callAmount == callAmount &&
    other.callUnit == callUnit;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (withCall == null ? 0 : withCall!.hashCode) +
    (callType == null ? 0 : callType!.hashCode) +
    (callAmount == null ? 0 : callAmount!.hashCode) +
    (callUnit == null ? 0 : callUnit!.hashCode);

  @override
  String toString() => 'TopUpPackageCall[withCall=$withCall, callType=$callType, callAmount=$callAmount, callUnit=$callUnit]';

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
    if (this.callAmount != null) {
      json[r'callAmount'] = this.callAmount;
    } else {
      json[r'callAmount'] = null;
    }
    if (this.callUnit != null) {
      json[r'callUnit'] = this.callUnit;
    } else {
      json[r'callUnit'] = null;
    }
    return json;
  }

  /// Returns a new [TopUpPackageCall] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static TopUpPackageCall? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "TopUpPackageCall[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "TopUpPackageCall[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return TopUpPackageCall(
        withCall: mapValueOfType<bool>(json, r'withCall'),
        callType: mapValueOfType<String>(json, r'callType'),
        callAmount: json[r'callAmount'] == null
            ? null
            : num.parse('${json[r'callAmount']}'),
        callUnit: mapValueOfType<String>(json, r'callUnit'),
      );
    }
    return null;
  }

  static List<TopUpPackageCall> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <TopUpPackageCall>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = TopUpPackageCall.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, TopUpPackageCall> mapFromJson(dynamic json) {
    final map = <String, TopUpPackageCall>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = TopUpPackageCall.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of TopUpPackageCall-objects as value to a dart map
  static Map<String, List<TopUpPackageCall>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<TopUpPackageCall>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = TopUpPackageCall.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

