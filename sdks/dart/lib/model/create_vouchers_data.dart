//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of roamify.api;

class CreateVouchersData {
  /// Returns a new [CreateVouchersData] instance.
  CreateVouchersData({
    this.referenceId,
    this.requestedQuantity,
    this.quantity,
    this.vouchers = const [],
  });

  /// The reference ID you sent, or an empty string if you did not send one.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? referenceId;

  /// How many vouchers you asked for.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? requestedQuantity;

  /// How many vouchers were actually created.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? quantity;

  /// The vouchers that were created.
  List<Voucher> vouchers;

  @override
  bool operator ==(Object other) => identical(this, other) || other is CreateVouchersData &&
    other.referenceId == referenceId &&
    other.requestedQuantity == requestedQuantity &&
    other.quantity == quantity &&
    _deepEquality.equals(other.vouchers, vouchers);

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (referenceId == null ? 0 : referenceId!.hashCode) +
    (requestedQuantity == null ? 0 : requestedQuantity!.hashCode) +
    (quantity == null ? 0 : quantity!.hashCode) +
    (vouchers.hashCode);

  @override
  String toString() => 'CreateVouchersData[referenceId=$referenceId, requestedQuantity=$requestedQuantity, quantity=$quantity, vouchers=$vouchers]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.referenceId != null) {
      json[r'referenceId'] = this.referenceId;
    } else {
      json[r'referenceId'] = null;
    }
    if (this.requestedQuantity != null) {
      json[r'requestedQuantity'] = this.requestedQuantity;
    } else {
      json[r'requestedQuantity'] = null;
    }
    if (this.quantity != null) {
      json[r'quantity'] = this.quantity;
    } else {
      json[r'quantity'] = null;
    }
      json[r'vouchers'] = this.vouchers;
    return json;
  }

  /// Returns a new [CreateVouchersData] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static CreateVouchersData? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "CreateVouchersData[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "CreateVouchersData[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return CreateVouchersData(
        referenceId: mapValueOfType<String>(json, r'referenceId'),
        requestedQuantity: mapValueOfType<int>(json, r'requestedQuantity'),
        quantity: mapValueOfType<int>(json, r'quantity'),
        vouchers: Voucher.listFromJson(json[r'vouchers']),
      );
    }
    return null;
  }

  static List<CreateVouchersData> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <CreateVouchersData>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = CreateVouchersData.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, CreateVouchersData> mapFromJson(dynamic json) {
    final map = <String, CreateVouchersData>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = CreateVouchersData.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of CreateVouchersData-objects as value to a dart map
  static Map<String, List<CreateVouchersData>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<CreateVouchersData>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = CreateVouchersData.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

