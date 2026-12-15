//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of roamify.api;

class RefundEventData {
  /// Returns a new [RefundEventData] instance.
  RefundEventData({
    this.timestamp,
    this.refundId,
    this.status,
    this.productType,
    this.esimId,
    this.iccid,
    this.referenceId,
    this.orderId,
    this.reason,
    this.amount,
    this.currency,
    this.balanceCreditUsd,
    this.transactionId,
    this.paymentMethod,
    this.rejectionReason,
    this.rejectionNote,
    this.requestedAt,
    this.processedAt,
  });

  /// The time when the event was sent, in unix timestamp format (seconds since epoch).
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  num? timestamp;

  /// The ID of the refund request.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? refundId;

  /// The status of the request.
  RefundEventDataStatusEnum? status;

  /// The refunded product. Always `esim` for now.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? productType;

  /// The unique identifier of the eSIM.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? esimId;

  /// The ICCID of the eSIM, or an empty string if the eSIM was never redeemed.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? iccid;

  /// The `referenceId` of the order, or an empty string.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? referenceId;

  /// The ID of the order the eSIM belongs to.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? orderId;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  RefundReason? reason;

  /// The amount refunded, in `currency`. `null` for `rejected`.
  num? amount;

  /// The currency of `amount`. `null` for `rejected`.
  String? currency;

  /// The amount credited to your balance in USD, when the order was paid with your balance. Otherwise `null`.
  num? balanceCreditUsd;

  /// The ID of the refund of the payment. `null` for `rejected`.
  String? transactionId;

  /// How the order was paid, in lowercase. `null` for `rejected`.
  String? paymentMethod;

  /// Why support rejected the request, for `rejected` only. Otherwise `null`.
  String? rejectionReason;

  /// Support's explanation, for `rejected` only, when given. Otherwise `null`.
  String? rejectionNote;

  /// When the request was created, in unix timestamp format.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  num? requestedAt;

  /// When the request was decided, in unix timestamp format, or `null`.
  num? processedAt;

  @override
  bool operator ==(Object other) => identical(this, other) || other is RefundEventData &&
    other.timestamp == timestamp &&
    other.refundId == refundId &&
    other.status == status &&
    other.productType == productType &&
    other.esimId == esimId &&
    other.iccid == iccid &&
    other.referenceId == referenceId &&
    other.orderId == orderId &&
    other.reason == reason &&
    other.amount == amount &&
    other.currency == currency &&
    other.balanceCreditUsd == balanceCreditUsd &&
    other.transactionId == transactionId &&
    other.paymentMethod == paymentMethod &&
    other.rejectionReason == rejectionReason &&
    other.rejectionNote == rejectionNote &&
    other.requestedAt == requestedAt &&
    other.processedAt == processedAt;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (timestamp == null ? 0 : timestamp!.hashCode) +
    (refundId == null ? 0 : refundId!.hashCode) +
    (status == null ? 0 : status!.hashCode) +
    (productType == null ? 0 : productType!.hashCode) +
    (esimId == null ? 0 : esimId!.hashCode) +
    (iccid == null ? 0 : iccid!.hashCode) +
    (referenceId == null ? 0 : referenceId!.hashCode) +
    (orderId == null ? 0 : orderId!.hashCode) +
    (reason == null ? 0 : reason!.hashCode) +
    (amount == null ? 0 : amount!.hashCode) +
    (currency == null ? 0 : currency!.hashCode) +
    (balanceCreditUsd == null ? 0 : balanceCreditUsd!.hashCode) +
    (transactionId == null ? 0 : transactionId!.hashCode) +
    (paymentMethod == null ? 0 : paymentMethod!.hashCode) +
    (rejectionReason == null ? 0 : rejectionReason!.hashCode) +
    (rejectionNote == null ? 0 : rejectionNote!.hashCode) +
    (requestedAt == null ? 0 : requestedAt!.hashCode) +
    (processedAt == null ? 0 : processedAt!.hashCode);

  @override
  String toString() => 'RefundEventData[timestamp=$timestamp, refundId=$refundId, status=$status, productType=$productType, esimId=$esimId, iccid=$iccid, referenceId=$referenceId, orderId=$orderId, reason=$reason, amount=$amount, currency=$currency, balanceCreditUsd=$balanceCreditUsd, transactionId=$transactionId, paymentMethod=$paymentMethod, rejectionReason=$rejectionReason, rejectionNote=$rejectionNote, requestedAt=$requestedAt, processedAt=$processedAt]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.timestamp != null) {
      json[r'timestamp'] = this.timestamp;
    } else {
      json[r'timestamp'] = null;
    }
    if (this.refundId != null) {
      json[r'refund_id'] = this.refundId;
    } else {
      json[r'refund_id'] = null;
    }
    if (this.status != null) {
      json[r'status'] = this.status;
    } else {
      json[r'status'] = null;
    }
    if (this.productType != null) {
      json[r'product_type'] = this.productType;
    } else {
      json[r'product_type'] = null;
    }
    if (this.esimId != null) {
      json[r'esim_id'] = this.esimId;
    } else {
      json[r'esim_id'] = null;
    }
    if (this.iccid != null) {
      json[r'iccid'] = this.iccid;
    } else {
      json[r'iccid'] = null;
    }
    if (this.referenceId != null) {
      json[r'reference_id'] = this.referenceId;
    } else {
      json[r'reference_id'] = null;
    }
    if (this.orderId != null) {
      json[r'order_id'] = this.orderId;
    } else {
      json[r'order_id'] = null;
    }
    if (this.reason != null) {
      json[r'reason'] = this.reason;
    } else {
      json[r'reason'] = null;
    }
    if (this.amount != null) {
      json[r'amount'] = this.amount;
    } else {
      json[r'amount'] = null;
    }
    if (this.currency != null) {
      json[r'currency'] = this.currency;
    } else {
      json[r'currency'] = null;
    }
    if (this.balanceCreditUsd != null) {
      json[r'balance_credit_usd'] = this.balanceCreditUsd;
    } else {
      json[r'balance_credit_usd'] = null;
    }
    if (this.transactionId != null) {
      json[r'transaction_id'] = this.transactionId;
    } else {
      json[r'transaction_id'] = null;
    }
    if (this.paymentMethod != null) {
      json[r'payment_method'] = this.paymentMethod;
    } else {
      json[r'payment_method'] = null;
    }
    if (this.rejectionReason != null) {
      json[r'rejection_reason'] = this.rejectionReason;
    } else {
      json[r'rejection_reason'] = null;
    }
    if (this.rejectionNote != null) {
      json[r'rejection_note'] = this.rejectionNote;
    } else {
      json[r'rejection_note'] = null;
    }
    if (this.requestedAt != null) {
      json[r'requested_at'] = this.requestedAt;
    } else {
      json[r'requested_at'] = null;
    }
    if (this.processedAt != null) {
      json[r'processed_at'] = this.processedAt;
    } else {
      json[r'processed_at'] = null;
    }
    return json;
  }

  /// Returns a new [RefundEventData] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static RefundEventData? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "RefundEventData[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "RefundEventData[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return RefundEventData(
        timestamp: num.parse('${json[r'timestamp']}'),
        refundId: mapValueOfType<String>(json, r'refund_id'),
        status: RefundEventDataStatusEnum.fromJson(json[r'status']),
        productType: mapValueOfType<String>(json, r'product_type'),
        esimId: mapValueOfType<String>(json, r'esim_id'),
        iccid: mapValueOfType<String>(json, r'iccid'),
        referenceId: mapValueOfType<String>(json, r'reference_id'),
        orderId: mapValueOfType<String>(json, r'order_id'),
        reason: RefundReason.fromJson(json[r'reason']),
        amount: json[r'amount'] == null
            ? null
            : num.parse('${json[r'amount']}'),
        currency: mapValueOfType<String>(json, r'currency'),
        balanceCreditUsd: json[r'balance_credit_usd'] == null
            ? null
            : num.parse('${json[r'balance_credit_usd']}'),
        transactionId: mapValueOfType<String>(json, r'transaction_id'),
        paymentMethod: mapValueOfType<String>(json, r'payment_method'),
        rejectionReason: mapValueOfType<String>(json, r'rejection_reason'),
        rejectionNote: mapValueOfType<String>(json, r'rejection_note'),
        requestedAt: num.parse('${json[r'requested_at']}'),
        processedAt: json[r'processed_at'] == null
            ? null
            : num.parse('${json[r'processed_at']}'),
      );
    }
    return null;
  }

  static List<RefundEventData> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <RefundEventData>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RefundEventData.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, RefundEventData> mapFromJson(dynamic json) {
    final map = <String, RefundEventData>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = RefundEventData.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of RefundEventData-objects as value to a dart map
  static Map<String, List<RefundEventData>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<RefundEventData>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = RefundEventData.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

/// The status of the request.
class RefundEventDataStatusEnum {
  /// Instantiate a new enum with the provided [value].
  const RefundEventDataStatusEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const REFUNDED = RefundEventDataStatusEnum._(r'REFUNDED');
  static const REJECTED = RefundEventDataStatusEnum._(r'REJECTED');

  /// List of all possible values in this [enum][RefundEventDataStatusEnum].
  static const values = <RefundEventDataStatusEnum>[
    REFUNDED,
    REJECTED,
  ];

  static RefundEventDataStatusEnum? fromJson(dynamic value) => RefundEventDataStatusEnumTypeTransformer().decode(value);

  static List<RefundEventDataStatusEnum> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <RefundEventDataStatusEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RefundEventDataStatusEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [RefundEventDataStatusEnum] to String,
/// and [decode] dynamic data back to [RefundEventDataStatusEnum].
class RefundEventDataStatusEnumTypeTransformer {
  factory RefundEventDataStatusEnumTypeTransformer() => _instance ??= const RefundEventDataStatusEnumTypeTransformer._();

  const RefundEventDataStatusEnumTypeTransformer._();

  String encode(RefundEventDataStatusEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a RefundEventDataStatusEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  RefundEventDataStatusEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'REFUNDED': return RefundEventDataStatusEnum.REFUNDED;
        case r'REJECTED': return RefundEventDataStatusEnum.REJECTED;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [RefundEventDataStatusEnumTypeTransformer] instance.
  static RefundEventDataStatusEnumTypeTransformer? _instance;
}


