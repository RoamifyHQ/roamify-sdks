//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of roamify.api;

class PartnerBalanceEventData {
  /// Returns a new [PartnerBalanceEventData] instance.
  PartnerBalanceEventData({
    this.timestamp,
    this.balance,
    this.threshold,
    this.thresholdPercentage,
    this.currency,
  });

  /// The time when the event was triggered, in unix timestamp format (seconds since epoch).
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  num? timestamp;

  /// The currency balance amount.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  num? balance;

  /// The threshold amount that triggered the event, if applicable.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  num? threshold;

  /// The percentage of the threshold relative to the total balance, if applicable.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  num? thresholdPercentage;

  /// The currency of the balance, in ISO 4217 format (e.g., USD, EUR).
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? currency;

  @override
  bool operator ==(Object other) => identical(this, other) || other is PartnerBalanceEventData &&
    other.timestamp == timestamp &&
    other.balance == balance &&
    other.threshold == threshold &&
    other.thresholdPercentage == thresholdPercentage &&
    other.currency == currency;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (timestamp == null ? 0 : timestamp!.hashCode) +
    (balance == null ? 0 : balance!.hashCode) +
    (threshold == null ? 0 : threshold!.hashCode) +
    (thresholdPercentage == null ? 0 : thresholdPercentage!.hashCode) +
    (currency == null ? 0 : currency!.hashCode);

  @override
  String toString() => 'PartnerBalanceEventData[timestamp=$timestamp, balance=$balance, threshold=$threshold, thresholdPercentage=$thresholdPercentage, currency=$currency]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.timestamp != null) {
      json[r'timestamp'] = this.timestamp;
    } else {
      json[r'timestamp'] = null;
    }
    if (this.balance != null) {
      json[r'balance'] = this.balance;
    } else {
      json[r'balance'] = null;
    }
    if (this.threshold != null) {
      json[r'threshold'] = this.threshold;
    } else {
      json[r'threshold'] = null;
    }
    if (this.thresholdPercentage != null) {
      json[r'threshold_percentage'] = this.thresholdPercentage;
    } else {
      json[r'threshold_percentage'] = null;
    }
    if (this.currency != null) {
      json[r'currency'] = this.currency;
    } else {
      json[r'currency'] = null;
    }
    return json;
  }

  /// Returns a new [PartnerBalanceEventData] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static PartnerBalanceEventData? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "PartnerBalanceEventData[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "PartnerBalanceEventData[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return PartnerBalanceEventData(
        timestamp: num.parse('${json[r'timestamp']}'),
        balance: num.parse('${json[r'balance']}'),
        threshold: num.parse('${json[r'threshold']}'),
        thresholdPercentage: num.parse('${json[r'threshold_percentage']}'),
        currency: mapValueOfType<String>(json, r'currency'),
      );
    }
    return null;
  }

  static List<PartnerBalanceEventData> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <PartnerBalanceEventData>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = PartnerBalanceEventData.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, PartnerBalanceEventData> mapFromJson(dynamic json) {
    final map = <String, PartnerBalanceEventData>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = PartnerBalanceEventData.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of PartnerBalanceEventData-objects as value to a dart map
  static Map<String, List<PartnerBalanceEventData>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<PartnerBalanceEventData>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = PartnerBalanceEventData.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

