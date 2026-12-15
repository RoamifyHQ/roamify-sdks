//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of roamify.api;

class AffiliateOrderEventDataOrderData {
  /// Returns a new [AffiliateOrderEventDataOrderData] instance.
  AffiliateOrderEventDataOrderData({
    this.orderId,
    this.orderTotal,
    this.orderAdjustment,
    this.orderSubtotal,
    this.orderDiscount,
    this.orderCurrency,
    this.orderStatus,
    this.orderItems = const [],
  });

  /// The unique identifier of the order.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? orderId;

  /// The total amount of the order.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  num? orderTotal;

  /// The adjusted total amount of the order after any redeemable credits or adjustments.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  num? orderAdjustment;

  /// The subtotal amount of the order before any discounts.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  num? orderSubtotal;

  /// The discount applied to the order, if any.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  num? orderDiscount;

  /// The currency of the order, in ISO 4217 format (e.g., USD, EUR).
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? orderCurrency;

  /// The status of the order. Possible values include `completed`, `pending`, `failed` and `refunded`.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? orderStatus;

  /// Items included in the order.
  List<AffiliateOrderEventDataOrderDataOrderItemsInner> orderItems;

  @override
  bool operator ==(Object other) => identical(this, other) || other is AffiliateOrderEventDataOrderData &&
    other.orderId == orderId &&
    other.orderTotal == orderTotal &&
    other.orderAdjustment == orderAdjustment &&
    other.orderSubtotal == orderSubtotal &&
    other.orderDiscount == orderDiscount &&
    other.orderCurrency == orderCurrency &&
    other.orderStatus == orderStatus &&
    _deepEquality.equals(other.orderItems, orderItems);

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (orderId == null ? 0 : orderId!.hashCode) +
    (orderTotal == null ? 0 : orderTotal!.hashCode) +
    (orderAdjustment == null ? 0 : orderAdjustment!.hashCode) +
    (orderSubtotal == null ? 0 : orderSubtotal!.hashCode) +
    (orderDiscount == null ? 0 : orderDiscount!.hashCode) +
    (orderCurrency == null ? 0 : orderCurrency!.hashCode) +
    (orderStatus == null ? 0 : orderStatus!.hashCode) +
    (orderItems.hashCode);

  @override
  String toString() => 'AffiliateOrderEventDataOrderData[orderId=$orderId, orderTotal=$orderTotal, orderAdjustment=$orderAdjustment, orderSubtotal=$orderSubtotal, orderDiscount=$orderDiscount, orderCurrency=$orderCurrency, orderStatus=$orderStatus, orderItems=$orderItems]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.orderId != null) {
      json[r'order_id'] = this.orderId;
    } else {
      json[r'order_id'] = null;
    }
    if (this.orderTotal != null) {
      json[r'order_total'] = this.orderTotal;
    } else {
      json[r'order_total'] = null;
    }
    if (this.orderAdjustment != null) {
      json[r'order_adjustment'] = this.orderAdjustment;
    } else {
      json[r'order_adjustment'] = null;
    }
    if (this.orderSubtotal != null) {
      json[r'order_subtotal'] = this.orderSubtotal;
    } else {
      json[r'order_subtotal'] = null;
    }
    if (this.orderDiscount != null) {
      json[r'order_discount'] = this.orderDiscount;
    } else {
      json[r'order_discount'] = null;
    }
    if (this.orderCurrency != null) {
      json[r'order_currency'] = this.orderCurrency;
    } else {
      json[r'order_currency'] = null;
    }
    if (this.orderStatus != null) {
      json[r'order_status'] = this.orderStatus;
    } else {
      json[r'order_status'] = null;
    }
      json[r'order_items'] = this.orderItems;
    return json;
  }

  /// Returns a new [AffiliateOrderEventDataOrderData] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static AffiliateOrderEventDataOrderData? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "AffiliateOrderEventDataOrderData[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "AffiliateOrderEventDataOrderData[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return AffiliateOrderEventDataOrderData(
        orderId: mapValueOfType<String>(json, r'order_id'),
        orderTotal: num.parse('${json[r'order_total']}'),
        orderAdjustment: num.parse('${json[r'order_adjustment']}'),
        orderSubtotal: num.parse('${json[r'order_subtotal']}'),
        orderDiscount: num.parse('${json[r'order_discount']}'),
        orderCurrency: mapValueOfType<String>(json, r'order_currency'),
        orderStatus: mapValueOfType<String>(json, r'order_status'),
        orderItems: AffiliateOrderEventDataOrderDataOrderItemsInner.listFromJson(json[r'order_items']),
      );
    }
    return null;
  }

  static List<AffiliateOrderEventDataOrderData> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <AffiliateOrderEventDataOrderData>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = AffiliateOrderEventDataOrderData.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, AffiliateOrderEventDataOrderData> mapFromJson(dynamic json) {
    final map = <String, AffiliateOrderEventDataOrderData>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = AffiliateOrderEventDataOrderData.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of AffiliateOrderEventDataOrderData-objects as value to a dart map
  static Map<String, List<AffiliateOrderEventDataOrderData>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<AffiliateOrderEventDataOrderData>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = AffiliateOrderEventDataOrderData.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

