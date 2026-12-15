//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of roamify.api;

class CreatedRefundRequest {
  /// Returns a new [CreatedRefundRequest] instance.
  CreatedRefundRequest({
    this.refundId,
    this.status,
    this.productType,
    this.item,
    this.reason,
    this.notes,
    this.amount,
    this.currency,
    this.balanceCreditUsd,
    this.transaction,
    this.rejectionReason,
    this.rejectionNote,
    this.createdAt,
    this.updatedAt,
    this.processedAt,
    this.cancelledAt,
    this.history = const [],
    this.tracking,
  });

  /// The ID of the request.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? refundId;

  /// `PENDING`, `PROCESSING`, `REFUNDED`, `REJECTED` or `CANCELLED`.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? status;

  /// Always `esim` for now.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? productType;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  RefundItem? item;

  /// The reason you sent. See `RefundReason`.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? reason;

  /// Your notes.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? notes;

  /// The amount refunded, in `currency`. `null` until the request is `REFUNDED`.
  num? amount;

  /// The currency of `amount`.
  String? currency;

  /// The amount credited to your balance in USD, for orders paid with your balance.
  num? balanceCreditUsd;

  RefundTransaction? transaction;

  /// Why support rejected it: `DATA_USED`, `ESIM_ACTIVATED`, `OUTSIDE_REFUND_WINDOW`, `ESIM_EXPIRED`, `NETWORK_CONDITIONS_ONLY`, `INSUFFICIENT_INFORMATION`, `DUPLICATE_REQUEST` or `OTHER`; null unless rejected.
  String? rejectionReason;

  /// Support's explanation, when given.
  String? rejectionNote;

  /// Unix timestamp in seconds.
  num? createdAt;

  /// Unix timestamp in seconds.
  num? updatedAt;

  /// Unix timestamp in seconds.
  num? processedAt;

  /// Unix timestamp in seconds.
  num? cancelledAt;

  /// Status changes, oldest first.
  List<RefundHistoryEntry> history;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  RefundTracking? tracking;

  @override
  bool operator ==(Object other) => identical(this, other) || other is CreatedRefundRequest &&
    other.refundId == refundId &&
    other.status == status &&
    other.productType == productType &&
    other.item == item &&
    other.reason == reason &&
    other.notes == notes &&
    other.amount == amount &&
    other.currency == currency &&
    other.balanceCreditUsd == balanceCreditUsd &&
    other.transaction == transaction &&
    other.rejectionReason == rejectionReason &&
    other.rejectionNote == rejectionNote &&
    other.createdAt == createdAt &&
    other.updatedAt == updatedAt &&
    other.processedAt == processedAt &&
    other.cancelledAt == cancelledAt &&
    _deepEquality.equals(other.history, history) &&
    other.tracking == tracking;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (refundId == null ? 0 : refundId!.hashCode) +
    (status == null ? 0 : status!.hashCode) +
    (productType == null ? 0 : productType!.hashCode) +
    (item == null ? 0 : item!.hashCode) +
    (reason == null ? 0 : reason!.hashCode) +
    (notes == null ? 0 : notes!.hashCode) +
    (amount == null ? 0 : amount!.hashCode) +
    (currency == null ? 0 : currency!.hashCode) +
    (balanceCreditUsd == null ? 0 : balanceCreditUsd!.hashCode) +
    (transaction == null ? 0 : transaction!.hashCode) +
    (rejectionReason == null ? 0 : rejectionReason!.hashCode) +
    (rejectionNote == null ? 0 : rejectionNote!.hashCode) +
    (createdAt == null ? 0 : createdAt!.hashCode) +
    (updatedAt == null ? 0 : updatedAt!.hashCode) +
    (processedAt == null ? 0 : processedAt!.hashCode) +
    (cancelledAt == null ? 0 : cancelledAt!.hashCode) +
    (history.hashCode) +
    (tracking == null ? 0 : tracking!.hashCode);

  @override
  String toString() => 'CreatedRefundRequest[refundId=$refundId, status=$status, productType=$productType, item=$item, reason=$reason, notes=$notes, amount=$amount, currency=$currency, balanceCreditUsd=$balanceCreditUsd, transaction=$transaction, rejectionReason=$rejectionReason, rejectionNote=$rejectionNote, createdAt=$createdAt, updatedAt=$updatedAt, processedAt=$processedAt, cancelledAt=$cancelledAt, history=$history, tracking=$tracking]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.refundId != null) {
      json[r'refundId'] = this.refundId;
    } else {
      json[r'refundId'] = null;
    }
    if (this.status != null) {
      json[r'status'] = this.status;
    } else {
      json[r'status'] = null;
    }
    if (this.productType != null) {
      json[r'productType'] = this.productType;
    } else {
      json[r'productType'] = null;
    }
    if (this.item != null) {
      json[r'item'] = this.item;
    } else {
      json[r'item'] = null;
    }
    if (this.reason != null) {
      json[r'reason'] = this.reason;
    } else {
      json[r'reason'] = null;
    }
    if (this.notes != null) {
      json[r'notes'] = this.notes;
    } else {
      json[r'notes'] = null;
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
      json[r'balanceCreditUsd'] = this.balanceCreditUsd;
    } else {
      json[r'balanceCreditUsd'] = null;
    }
    if (this.transaction != null) {
      json[r'transaction'] = this.transaction;
    } else {
      json[r'transaction'] = null;
    }
    if (this.rejectionReason != null) {
      json[r'rejectionReason'] = this.rejectionReason;
    } else {
      json[r'rejectionReason'] = null;
    }
    if (this.rejectionNote != null) {
      json[r'rejectionNote'] = this.rejectionNote;
    } else {
      json[r'rejectionNote'] = null;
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
    if (this.processedAt != null) {
      json[r'processedAt'] = this.processedAt;
    } else {
      json[r'processedAt'] = null;
    }
    if (this.cancelledAt != null) {
      json[r'cancelledAt'] = this.cancelledAt;
    } else {
      json[r'cancelledAt'] = null;
    }
      json[r'history'] = this.history;
    if (this.tracking != null) {
      json[r'tracking'] = this.tracking;
    } else {
      json[r'tracking'] = null;
    }
    return json;
  }

  /// Returns a new [CreatedRefundRequest] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static CreatedRefundRequest? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "CreatedRefundRequest[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "CreatedRefundRequest[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return CreatedRefundRequest(
        refundId: mapValueOfType<String>(json, r'refundId'),
        status: mapValueOfType<String>(json, r'status'),
        productType: mapValueOfType<String>(json, r'productType'),
        item: RefundItem.fromJson(json[r'item']),
        reason: mapValueOfType<String>(json, r'reason'),
        notes: mapValueOfType<String>(json, r'notes'),
        amount: json[r'amount'] == null
            ? null
            : num.parse('${json[r'amount']}'),
        currency: mapValueOfType<String>(json, r'currency'),
        balanceCreditUsd: json[r'balanceCreditUsd'] == null
            ? null
            : num.parse('${json[r'balanceCreditUsd']}'),
        transaction: RefundTransaction.fromJson(json[r'transaction']),
        rejectionReason: mapValueOfType<String>(json, r'rejectionReason'),
        rejectionNote: mapValueOfType<String>(json, r'rejectionNote'),
        createdAt: json[r'createdAt'] == null
            ? null
            : num.parse('${json[r'createdAt']}'),
        updatedAt: json[r'updatedAt'] == null
            ? null
            : num.parse('${json[r'updatedAt']}'),
        processedAt: json[r'processedAt'] == null
            ? null
            : num.parse('${json[r'processedAt']}'),
        cancelledAt: json[r'cancelledAt'] == null
            ? null
            : num.parse('${json[r'cancelledAt']}'),
        history: RefundHistoryEntry.listFromJson(json[r'history']),
        tracking: RefundTracking.fromJson(json[r'tracking']),
      );
    }
    return null;
  }

  static List<CreatedRefundRequest> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <CreatedRefundRequest>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = CreatedRefundRequest.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, CreatedRefundRequest> mapFromJson(dynamic json) {
    final map = <String, CreatedRefundRequest>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = CreatedRefundRequest.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of CreatedRefundRequest-objects as value to a dart map
  static Map<String, List<CreatedRefundRequest>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<CreatedRefundRequest>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = CreatedRefundRequest.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

