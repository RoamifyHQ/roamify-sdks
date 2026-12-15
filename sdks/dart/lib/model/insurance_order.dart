//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of roamify.api;

class InsuranceOrder {
  /// Returns a new [InsuranceOrder] instance.
  InsuranceOrder({
    this.id,
    this.referenceId,
    this.orderType,
    this.status,
    this.total,
    this.currency,
    this.createdAt,
    this.updatedAt,
    this.items = const [],
  });

  /// The ID of the insurance order.
  String? id;

  /// The reference ID you provided, or an empty string.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? referenceId;

  /// How the order was placed. Always `api` for orders created through `POST /api/insurance/order`.
  String? orderType;

  /// The status of the order.
  String? status;

  /// The total charged for the order.
  num? total;

  /// The currency of `total`.
  String? currency;

  /// The Unix timestamp of when the order was created.
  num? createdAt;

  /// The Unix timestamp of when the order was last updated.
  num? updatedAt;

  /// One entry per reserved policy. A `quantity` of `2` produces two entries sharing the same `packageId`, each with a distinct `policyId`.
  List<InsuranceOrderItem> items;

  @override
  bool operator ==(Object other) => identical(this, other) || other is InsuranceOrder &&
    other.id == id &&
    other.referenceId == referenceId &&
    other.orderType == orderType &&
    other.status == status &&
    other.total == total &&
    other.currency == currency &&
    other.createdAt == createdAt &&
    other.updatedAt == updatedAt &&
    _deepEquality.equals(other.items, items);

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (id == null ? 0 : id!.hashCode) +
    (referenceId == null ? 0 : referenceId!.hashCode) +
    (orderType == null ? 0 : orderType!.hashCode) +
    (status == null ? 0 : status!.hashCode) +
    (total == null ? 0 : total!.hashCode) +
    (currency == null ? 0 : currency!.hashCode) +
    (createdAt == null ? 0 : createdAt!.hashCode) +
    (updatedAt == null ? 0 : updatedAt!.hashCode) +
    (items.hashCode);

  @override
  String toString() => 'InsuranceOrder[id=$id, referenceId=$referenceId, orderType=$orderType, status=$status, total=$total, currency=$currency, createdAt=$createdAt, updatedAt=$updatedAt, items=$items]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.id != null) {
      json[r'id'] = this.id;
    } else {
      json[r'id'] = null;
    }
    if (this.referenceId != null) {
      json[r'referenceId'] = this.referenceId;
    } else {
      json[r'referenceId'] = null;
    }
    if (this.orderType != null) {
      json[r'orderType'] = this.orderType;
    } else {
      json[r'orderType'] = null;
    }
    if (this.status != null) {
      json[r'status'] = this.status;
    } else {
      json[r'status'] = null;
    }
    if (this.total != null) {
      json[r'total'] = this.total;
    } else {
      json[r'total'] = null;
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
      json[r'items'] = this.items;
    return json;
  }

  /// Returns a new [InsuranceOrder] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static InsuranceOrder? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "InsuranceOrder[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "InsuranceOrder[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return InsuranceOrder(
        id: mapValueOfType<String>(json, r'id'),
        referenceId: mapValueOfType<String>(json, r'referenceId'),
        orderType: mapValueOfType<String>(json, r'orderType'),
        status: mapValueOfType<String>(json, r'status'),
        total: json[r'total'] == null
            ? null
            : num.parse('${json[r'total']}'),
        currency: mapValueOfType<String>(json, r'currency'),
        createdAt: json[r'createdAt'] == null
            ? null
            : num.parse('${json[r'createdAt']}'),
        updatedAt: json[r'updatedAt'] == null
            ? null
            : num.parse('${json[r'updatedAt']}'),
        items: InsuranceOrderItem.listFromJson(json[r'items']),
      );
    }
    return null;
  }

  static List<InsuranceOrder> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <InsuranceOrder>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = InsuranceOrder.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, InsuranceOrder> mapFromJson(dynamic json) {
    final map = <String, InsuranceOrder>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = InsuranceOrder.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of InsuranceOrder-objects as value to a dart map
  static Map<String, List<InsuranceOrder>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<InsuranceOrder>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = InsuranceOrder.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

