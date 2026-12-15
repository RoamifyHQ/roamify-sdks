//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of roamify.api;

class RefundTransaction {
  /// Returns a new [RefundTransaction] instance.
  RefundTransaction({
    this.id,
    this.paymentMethod,
    this.paymentStatus,
    this.refundedAt,
  });

  /// Refund ID of the payment (for example a Stripe refund ID).
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? id;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? paymentMethod;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? paymentStatus;

  /// Unix seconds.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  num? refundedAt;

  @override
  bool operator ==(Object other) => identical(this, other) || other is RefundTransaction &&
    other.id == id &&
    other.paymentMethod == paymentMethod &&
    other.paymentStatus == paymentStatus &&
    other.refundedAt == refundedAt;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (id == null ? 0 : id!.hashCode) +
    (paymentMethod == null ? 0 : paymentMethod!.hashCode) +
    (paymentStatus == null ? 0 : paymentStatus!.hashCode) +
    (refundedAt == null ? 0 : refundedAt!.hashCode);

  @override
  String toString() => 'RefundTransaction[id=$id, paymentMethod=$paymentMethod, paymentStatus=$paymentStatus, refundedAt=$refundedAt]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.id != null) {
      json[r'id'] = this.id;
    } else {
      json[r'id'] = null;
    }
    if (this.paymentMethod != null) {
      json[r'paymentMethod'] = this.paymentMethod;
    } else {
      json[r'paymentMethod'] = null;
    }
    if (this.paymentStatus != null) {
      json[r'paymentStatus'] = this.paymentStatus;
    } else {
      json[r'paymentStatus'] = null;
    }
    if (this.refundedAt != null) {
      json[r'refundedAt'] = this.refundedAt;
    } else {
      json[r'refundedAt'] = null;
    }
    return json;
  }

  /// Returns a new [RefundTransaction] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static RefundTransaction? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "RefundTransaction[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "RefundTransaction[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return RefundTransaction(
        id: mapValueOfType<String>(json, r'id'),
        paymentMethod: mapValueOfType<String>(json, r'paymentMethod'),
        paymentStatus: mapValueOfType<String>(json, r'paymentStatus'),
        refundedAt: num.parse('${json[r'refundedAt']}'),
      );
    }
    return null;
  }

  static List<RefundTransaction> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <RefundTransaction>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RefundTransaction.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, RefundTransaction> mapFromJson(dynamic json) {
    final map = <String, RefundTransaction>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = RefundTransaction.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of RefundTransaction-objects as value to a dart map
  static Map<String, List<RefundTransaction>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<RefundTransaction>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = RefundTransaction.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

