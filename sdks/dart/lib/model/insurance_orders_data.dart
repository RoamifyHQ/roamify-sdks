//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of roamify.api;

class InsuranceOrdersData {
  /// Returns a new [InsuranceOrdersData] instance.
  InsuranceOrdersData({
    this.orders = const [],
  });

  List<InsuranceOrder> orders;

  @override
  bool operator ==(Object other) => identical(this, other) || other is InsuranceOrdersData &&
    _deepEquality.equals(other.orders, orders);

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (orders.hashCode);

  @override
  String toString() => 'InsuranceOrdersData[orders=$orders]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'orders'] = this.orders;
    return json;
  }

  /// Returns a new [InsuranceOrdersData] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static InsuranceOrdersData? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "InsuranceOrdersData[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "InsuranceOrdersData[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return InsuranceOrdersData(
        orders: InsuranceOrder.listFromJson(json[r'orders']),
      );
    }
    return null;
  }

  static List<InsuranceOrdersData> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <InsuranceOrdersData>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = InsuranceOrdersData.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, InsuranceOrdersData> mapFromJson(dynamic json) {
    final map = <String, InsuranceOrdersData>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = InsuranceOrdersData.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of InsuranceOrdersData-objects as value to a dart map
  static Map<String, List<InsuranceOrdersData>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<InsuranceOrdersData>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = InsuranceOrdersData.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

