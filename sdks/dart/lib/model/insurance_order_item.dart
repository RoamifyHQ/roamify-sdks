//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of roamify.api;

class InsuranceOrderItem {
  /// Returns a new [InsuranceOrderItem] instance.
  InsuranceOrderItem({
    this.policyId,
    this.packageId,
    this.package,
    this.type,
    this.price,
    this.currency,
    this.createdAt,
    this.updatedAt,
  });

  /// The ID of the reserved policy. Pass this to `POST /api/insurance/apply`.
  String? policyId;

  /// The ID of the insurance package that was ordered.
  String? packageId;

  /// The display name of the package.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? package;

  /// The service type. Always `insurance`.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? type;

  /// The price of the package.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  num? price;

  /// The currency of `price`.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? currency;

  /// The Unix timestamp of when the order was created.
  num? createdAt;

  /// The Unix timestamp of when the order was last updated.
  num? updatedAt;

  @override
  bool operator ==(Object other) => identical(this, other) || other is InsuranceOrderItem &&
    other.policyId == policyId &&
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
    (policyId == null ? 0 : policyId!.hashCode) +
    (packageId == null ? 0 : packageId!.hashCode) +
    (package == null ? 0 : package!.hashCode) +
    (type == null ? 0 : type!.hashCode) +
    (price == null ? 0 : price!.hashCode) +
    (currency == null ? 0 : currency!.hashCode) +
    (createdAt == null ? 0 : createdAt!.hashCode) +
    (updatedAt == null ? 0 : updatedAt!.hashCode);

  @override
  String toString() => 'InsuranceOrderItem[policyId=$policyId, packageId=$packageId, package=$package, type=$type, price=$price, currency=$currency, createdAt=$createdAt, updatedAt=$updatedAt]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.policyId != null) {
      json[r'policyId'] = this.policyId;
    } else {
      json[r'policyId'] = null;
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

  /// Returns a new [InsuranceOrderItem] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static InsuranceOrderItem? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "InsuranceOrderItem[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "InsuranceOrderItem[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return InsuranceOrderItem(
        policyId: mapValueOfType<String>(json, r'policyId'),
        packageId: mapValueOfType<String>(json, r'packageId'),
        package: mapValueOfType<String>(json, r'package'),
        type: mapValueOfType<String>(json, r'type'),
        price: num.parse('${json[r'price']}'),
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

  static List<InsuranceOrderItem> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <InsuranceOrderItem>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = InsuranceOrderItem.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, InsuranceOrderItem> mapFromJson(dynamic json) {
    final map = <String, InsuranceOrderItem>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = InsuranceOrderItem.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of InsuranceOrderItem-objects as value to a dart map
  static Map<String, List<InsuranceOrderItem>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<InsuranceOrderItem>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = InsuranceOrderItem.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

