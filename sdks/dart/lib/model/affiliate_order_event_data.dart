//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of roamify.api;

class AffiliateOrderEventData {
  /// Returns a new [AffiliateOrderEventData] instance.
  AffiliateOrderEventData({
    this.timestamp,
    this.partnerName,
    this.partnerId,
    this.commissionRate,
    this.commissionAmount,
    this.orderData,
  });

  /// The time when the event was triggered, in unix timestamp format (seconds since epoch).
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  num? timestamp;

  /// The name of the affiliate partner.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? partnerName;

  /// The unique identifier of the affiliate account.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? partnerId;

  /// The commission rate for the order, expressed as a percentage.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  num? commissionRate;

  /// The total commission amount earned from the order.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  num? commissionAmount;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  AffiliateOrderEventDataOrderData? orderData;

  @override
  bool operator ==(Object other) => identical(this, other) || other is AffiliateOrderEventData &&
    other.timestamp == timestamp &&
    other.partnerName == partnerName &&
    other.partnerId == partnerId &&
    other.commissionRate == commissionRate &&
    other.commissionAmount == commissionAmount &&
    other.orderData == orderData;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (timestamp == null ? 0 : timestamp!.hashCode) +
    (partnerName == null ? 0 : partnerName!.hashCode) +
    (partnerId == null ? 0 : partnerId!.hashCode) +
    (commissionRate == null ? 0 : commissionRate!.hashCode) +
    (commissionAmount == null ? 0 : commissionAmount!.hashCode) +
    (orderData == null ? 0 : orderData!.hashCode);

  @override
  String toString() => 'AffiliateOrderEventData[timestamp=$timestamp, partnerName=$partnerName, partnerId=$partnerId, commissionRate=$commissionRate, commissionAmount=$commissionAmount, orderData=$orderData]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.timestamp != null) {
      json[r'timestamp'] = this.timestamp;
    } else {
      json[r'timestamp'] = null;
    }
    if (this.partnerName != null) {
      json[r'partner_name'] = this.partnerName;
    } else {
      json[r'partner_name'] = null;
    }
    if (this.partnerId != null) {
      json[r'partner_id'] = this.partnerId;
    } else {
      json[r'partner_id'] = null;
    }
    if (this.commissionRate != null) {
      json[r'commission_rate'] = this.commissionRate;
    } else {
      json[r'commission_rate'] = null;
    }
    if (this.commissionAmount != null) {
      json[r'commission_amount'] = this.commissionAmount;
    } else {
      json[r'commission_amount'] = null;
    }
    if (this.orderData != null) {
      json[r'order_data'] = this.orderData;
    } else {
      json[r'order_data'] = null;
    }
    return json;
  }

  /// Returns a new [AffiliateOrderEventData] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static AffiliateOrderEventData? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "AffiliateOrderEventData[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "AffiliateOrderEventData[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return AffiliateOrderEventData(
        timestamp: num.parse('${json[r'timestamp']}'),
        partnerName: mapValueOfType<String>(json, r'partner_name'),
        partnerId: mapValueOfType<String>(json, r'partner_id'),
        commissionRate: num.parse('${json[r'commission_rate']}'),
        commissionAmount: num.parse('${json[r'commission_amount']}'),
        orderData: AffiliateOrderEventDataOrderData.fromJson(json[r'order_data']),
      );
    }
    return null;
  }

  static List<AffiliateOrderEventData> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <AffiliateOrderEventData>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = AffiliateOrderEventData.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, AffiliateOrderEventData> mapFromJson(dynamic json) {
    final map = <String, AffiliateOrderEventData>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = AffiliateOrderEventData.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of AffiliateOrderEventData-objects as value to a dart map
  static Map<String, List<AffiliateOrderEventData>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<AffiliateOrderEventData>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = AffiliateOrderEventData.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

