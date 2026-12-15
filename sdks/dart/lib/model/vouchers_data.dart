//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of roamify.api;

class VouchersData {
  /// Returns a new [VouchersData] instance.
  VouchersData({
    this.referenceId,
    this.vouchers = const [],
  });

  /// Echoes back the `referenceId` you filtered on, or an empty string if you did not filter by one.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? referenceId;

  List<Voucher> vouchers;

  @override
  bool operator ==(Object other) => identical(this, other) || other is VouchersData &&
    other.referenceId == referenceId &&
    _deepEquality.equals(other.vouchers, vouchers);

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (referenceId == null ? 0 : referenceId!.hashCode) +
    (vouchers.hashCode);

  @override
  String toString() => 'VouchersData[referenceId=$referenceId, vouchers=$vouchers]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.referenceId != null) {
      json[r'referenceId'] = this.referenceId;
    } else {
      json[r'referenceId'] = null;
    }
      json[r'vouchers'] = this.vouchers;
    return json;
  }

  /// Returns a new [VouchersData] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static VouchersData? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "VouchersData[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "VouchersData[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return VouchersData(
        referenceId: mapValueOfType<String>(json, r'referenceId'),
        vouchers: Voucher.listFromJson(json[r'vouchers']),
      );
    }
    return null;
  }

  static List<VouchersData> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <VouchersData>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = VouchersData.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, VouchersData> mapFromJson(dynamic json) {
    final map = <String, VouchersData>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = VouchersData.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of VouchersData-objects as value to a dart map
  static Map<String, List<VouchersData>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<VouchersData>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = VouchersData.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

