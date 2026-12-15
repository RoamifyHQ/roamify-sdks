//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of roamify.api;

class OrderItem {
  /// Returns a new [OrderItem] instance.
  OrderItem({
    this.esimId,
    this.packageId,
    this.package,
    this.type,
    this.price,
    this.currency,
    this.createdAt,
    this.updatedAt,
  });

  /// The ID of the eSIM. Use it with `POST /api/esim/apply`.
  String? esimId;

  String? packageId;

  String? package;

  /// The item type. Always `esim` (top-up items too).
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? type;

  num? price;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? currency;

  /// Unix timestamp (seconds since epoch).
  num? createdAt;

  /// Unix timestamp (seconds since epoch).
  num? updatedAt;

  @override
  bool operator ==(Object other) => identical(this, other) || other is OrderItem &&
    other.esimId == esimId &&
    other.packageId == packageId &&
    other.package == package &&
    other.type == type &&
    other.price == price &&
    other.currency == currency &&
    other.createdAt == createdAt &&
    other.updatedAt == updatedAt;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (esimId == null ? 0 : esimId!.hashCode) +
    (packageId == null ? 0 : packageId!.hashCode) +
    (package == null ? 0 : package!.hashCode) +
    (type == null ? 0 : type!.hashCode) +
    (price == null ? 0 : price!.hashCode) +
    (currency == null ? 0 : currency!.hashCode) +
    (createdAt == null ? 0 : createdAt!.hashCode) +
    (updatedAt == null ? 0 : updatedAt!.hashCode);

  @override
  String toString() => 'OrderItem[esimId=$esimId, packageId=$packageId, package=$package, type=$type, price=$price, currency=$currency, createdAt=$createdAt, updatedAt=$updatedAt]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.esimId != null) {
      json[r'esimId'] = this.esimId;
    } else {
      json[r'esimId'] = null;
    }
    if (this.packageId != null) {
      json[r'packageId'] = this.packageId;
    } else {
      json[r'packageId'] = null;
    }
    if (this.package != null) {
      json[r'package'] = this.package;
    } else {
      json[r'package'] = null;
    }
    if (this.type != null) {
      json[r'type'] = this.type;
    } else {
      json[r'type'] = null;
    }
    if (this.price != null) {
      json[r'price'] = this.price;
    } else {
      json[r'price'] = null;
    }
    if (this.currency != null) {
      json[r'currency'] = this.currency;
    } else {
      json[r'currency'] = null;
    }
    if (this.createdAt != null) {
      json[r'createdAt'] = this.createdAt;
    } else {
      json[r'createdAt'] = null;
    }
    if (this.updatedAt != null) {
      json[r'updatedAt'] = this.updatedAt;
    } else {
      json[r'updatedAt'] = null;
    }
    return json;
  }

  /// Returns a new [OrderItem] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static OrderItem? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "OrderItem[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "OrderItem[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return OrderItem(
        esimId: mapValueOfType<String>(json, r'esimId'),
        packageId: mapValueOfType<String>(json, r'packageId'),
        package: mapValueOfType<String>(json, r'package'),
        type: mapValueOfType<String>(json, r'type'),
        price: json[r'price'] == null
            ? null
            : num.parse('${json[r'price']}'),
        currency: mapValueOfType<String>(json, r'currency'),
        createdAt: json[r'createdAt'] == null
            ? null
            : num.parse('${json[r'createdAt']}'),
        updatedAt: json[r'updatedAt'] == null
            ? null
            : num.parse('${json[r'updatedAt']}'),
      );
    }
    return null;
  }

  static List<OrderItem> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <OrderItem>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = OrderItem.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, OrderItem> mapFromJson(dynamic json) {
    final map = <String, OrderItem>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = OrderItem.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of OrderItem-objects as value to a dart map
  static Map<String, List<OrderItem>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<OrderItem>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = OrderItem.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

