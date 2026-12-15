//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of roamify.api;

class EsimOrdersData {
  /// Returns a new [EsimOrdersData] instance.
  EsimOrdersData({
    this.orders = const [],
  });

  List<EsimOrder> orders;

  @override
  bool operator ==(Object other) => identical(this, other) || other is EsimOrdersData &&
    _deepEquality.equals(other.orders, orders);

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (orders.hashCode);

  @override
  String toString() => 'EsimOrdersData[orders=$orders]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'orders'] = this.orders;
    return json;
  }

  /// Returns a new [EsimOrdersData] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EsimOrdersData? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "EsimOrdersData[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "EsimOrdersData[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EsimOrdersData(
        orders: EsimOrder.listFromJson(json[r'orders']),
      );
    }
    return null;
  }

  static List<EsimOrdersData> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <EsimOrdersData>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EsimOrdersData.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EsimOrdersData> mapFromJson(dynamic json) {
    final map = <String, EsimOrdersData>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EsimOrdersData.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EsimOrdersData-objects as value to a dart map
  static Map<String, List<EsimOrdersData>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<EsimOrdersData>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EsimOrdersData.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

