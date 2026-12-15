//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of roamify.api;

class AffiliateOrderEventDataOrderDataOrderItemsInner {
  /// Returns a new [AffiliateOrderEventDataOrderDataOrderItemsInner] instance.
  AffiliateOrderEventDataOrderDataOrderItemsInner({
    this.itemId,
    this.itemName,
    this.itemQuantity,
    this.itemPrice,
  });

  /// The unique identifier of the item.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? itemId;

  /// The name of the item.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? itemName;

  /// The quantity of the item ordered.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  num? itemQuantity;

  /// The price of the item in USD.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  num? itemPrice;

  @override
  bool operator ==(Object other) => identical(this, other) || other is AffiliateOrderEventDataOrderDataOrderItemsInner &&
    other.itemId == itemId &&
    other.itemName == itemName &&
    other.itemQuantity == itemQuantity &&
    other.itemPrice == itemPrice;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (itemId == null ? 0 : itemId!.hashCode) +
    (itemName == null ? 0 : itemName!.hashCode) +
    (itemQuantity == null ? 0 : itemQuantity!.hashCode) +
    (itemPrice == null ? 0 : itemPrice!.hashCode);

  @override
  String toString() => 'AffiliateOrderEventDataOrderDataOrderItemsInner[itemId=$itemId, itemName=$itemName, itemQuantity=$itemQuantity, itemPrice=$itemPrice]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.itemId != null) {
      json[r'item_id'] = this.itemId;
    } else {
      json[r'item_id'] = null;
    }
    if (this.itemName != null) {
      json[r'item_name'] = this.itemName;
    } else {
      json[r'item_name'] = null;
    }
    if (this.itemQuantity != null) {
      json[r'item_quantity'] = this.itemQuantity;
    } else {
      json[r'item_quantity'] = null;
    }
    if (this.itemPrice != null) {
      json[r'item_price'] = this.itemPrice;
    } else {
      json[r'item_price'] = null;
    }
    return json;
  }

  /// Returns a new [AffiliateOrderEventDataOrderDataOrderItemsInner] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static AffiliateOrderEventDataOrderDataOrderItemsInner? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "AffiliateOrderEventDataOrderDataOrderItemsInner[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "AffiliateOrderEventDataOrderDataOrderItemsInner[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return AffiliateOrderEventDataOrderDataOrderItemsInner(
        itemId: mapValueOfType<String>(json, r'item_id'),
        itemName: mapValueOfType<String>(json, r'item_name'),
        itemQuantity: num.parse('${json[r'item_quantity']}'),
        itemPrice: num.parse('${json[r'item_price']}'),
      );
    }
    return null;
  }

  static List<AffiliateOrderEventDataOrderDataOrderItemsInner> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <AffiliateOrderEventDataOrderDataOrderItemsInner>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = AffiliateOrderEventDataOrderDataOrderItemsInner.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, AffiliateOrderEventDataOrderDataOrderItemsInner> mapFromJson(dynamic json) {
    final map = <String, AffiliateOrderEventDataOrderDataOrderItemsInner>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = AffiliateOrderEventDataOrderDataOrderItemsInner.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of AffiliateOrderEventDataOrderDataOrderItemsInner-objects as value to a dart map
  static Map<String, List<AffiliateOrderEventDataOrderDataOrderItemsInner>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<AffiliateOrderEventDataOrderDataOrderItemsInner>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = AffiliateOrderEventDataOrderDataOrderItemsInner.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

