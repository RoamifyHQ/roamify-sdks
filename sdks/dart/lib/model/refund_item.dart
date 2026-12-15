//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of roamify.api;

class RefundItem {
  /// Returns a new [RefundItem] instance.
  RefundItem({
    this.esimId,
    this.orderId,
    this.iccid,
    this.referenceId,
    this.countryName,
    this.optionName,
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? esimId;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? orderId;

  /// Only once the eSIM was redeemed.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? iccid;

  /// When known.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? referenceId;

  /// When known.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? countryName;

  /// When known.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? optionName;

  @override
  bool operator ==(Object other) => identical(this, other) || other is RefundItem &&
    other.esimId == esimId &&
    other.orderId == orderId &&
    other.iccid == iccid &&
    other.referenceId == referenceId &&
    other.countryName == countryName &&
    other.optionName == optionName;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (esimId == null ? 0 : esimId!.hashCode) +
    (orderId == null ? 0 : orderId!.hashCode) +
    (iccid == null ? 0 : iccid!.hashCode) +
    (referenceId == null ? 0 : referenceId!.hashCode) +
    (countryName == null ? 0 : countryName!.hashCode) +
    (optionName == null ? 0 : optionName!.hashCode);

  @override
  String toString() => 'RefundItem[esimId=$esimId, orderId=$orderId, iccid=$iccid, referenceId=$referenceId, countryName=$countryName, optionName=$optionName]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.esimId != null) {
      json[r'esimId'] = this.esimId;
    } else {
      json[r'esimId'] = null;
    }
    if (this.orderId != null) {
      json[r'orderId'] = this.orderId;
    } else {
      json[r'orderId'] = null;
    }
    if (this.iccid != null) {
      json[r'iccid'] = this.iccid;
    } else {
      json[r'iccid'] = null;
    }
    if (this.referenceId != null) {
      json[r'referenceId'] = this.referenceId;
    } else {
      json[r'referenceId'] = null;
    }
    if (this.countryName != null) {
      json[r'countryName'] = this.countryName;
    } else {
      json[r'countryName'] = null;
    }
    if (this.optionName != null) {
      json[r'optionName'] = this.optionName;
    } else {
      json[r'optionName'] = null;
    }
    return json;
  }

  /// Returns a new [RefundItem] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static RefundItem? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "RefundItem[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "RefundItem[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return RefundItem(
        esimId: mapValueOfType<String>(json, r'esimId'),
        orderId: mapValueOfType<String>(json, r'orderId'),
        iccid: mapValueOfType<String>(json, r'iccid'),
        referenceId: mapValueOfType<String>(json, r'referenceId'),
        countryName: mapValueOfType<String>(json, r'countryName'),
        optionName: mapValueOfType<String>(json, r'optionName'),
      );
    }
    return null;
  }

  static List<RefundItem> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <RefundItem>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RefundItem.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, RefundItem> mapFromJson(dynamic json) {
    final map = <String, RefundItem>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = RefundItem.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of RefundItem-objects as value to a dart map
  static Map<String, List<RefundItem>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<RefundItem>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = RefundItem.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

