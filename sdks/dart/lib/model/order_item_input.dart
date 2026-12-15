//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of roamify.api;

class OrderItemInput {
  /// Returns a new [OrderItemInput] instance.
  OrderItemInput({
    required this.packageId,
    required this.quantity,
  });

  /// The `packageId` from `GET /api/esim/packages`.
  String packageId;

  /// How many eSIMs of this package to buy. At least 1; the total across all items cannot exceed 5.
  ///
  /// Minimum value: 1
  int quantity;

  @override
  bool operator ==(Object other) => identical(this, other) || other is OrderItemInput &&
    other.packageId == packageId &&
    other.quantity == quantity;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (packageId.hashCode) +
    (quantity.hashCode);

  @override
  String toString() => 'OrderItemInput[packageId=$packageId, quantity=$quantity]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'packageId'] = this.packageId;
      json[r'quantity'] = this.quantity;
    return json;
  }

  /// Returns a new [OrderItemInput] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static OrderItemInput? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "OrderItemInput[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "OrderItemInput[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return OrderItemInput(
        packageId: mapValueOfType<String>(json, r'packageId')!,
        quantity: mapValueOfType<int>(json, r'quantity')!,
      );
    }
    return null;
  }

  static List<OrderItemInput> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <OrderItemInput>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = OrderItemInput.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, OrderItemInput> mapFromJson(dynamic json) {
    final map = <String, OrderItemInput>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = OrderItemInput.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of OrderItemInput-objects as value to a dart map
  static Map<String, List<OrderItemInput>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<OrderItemInput>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = OrderItemInput.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'packageId',
    'quantity',
  };
}

