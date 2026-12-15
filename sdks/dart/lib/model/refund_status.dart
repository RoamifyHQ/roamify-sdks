//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of roamify.api;

/// `PENDING`: submitted, not yet acted on; can be cancelled. `PROCESSING`: approved, refund being processed. `REFUNDED`: refund complete and the eSIM was deactivated. `REJECTED`: support rejected the request (see `rejectionReason`, `rejectionNote`). `CANCELLED`: you cancelled the request before review.
class RefundStatus {
  /// Instantiate a new enum with the provided [value].
  const RefundStatus._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const PENDING = RefundStatus._(r'PENDING');
  static const PROCESSING = RefundStatus._(r'PROCESSING');
  static const REFUNDED = RefundStatus._(r'REFUNDED');
  static const REJECTED = RefundStatus._(r'REJECTED');
  static const CANCELLED = RefundStatus._(r'CANCELLED');

  /// List of all possible values in this [enum][RefundStatus].
  static const values = <RefundStatus>[
    PENDING,
    PROCESSING,
    REFUNDED,
    REJECTED,
    CANCELLED,
  ];

  static RefundStatus? fromJson(dynamic value) => RefundStatusTypeTransformer().decode(value);

  static List<RefundStatus> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <RefundStatus>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RefundStatus.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [RefundStatus] to String,
/// and [decode] dynamic data back to [RefundStatus].
class RefundStatusTypeTransformer {
  factory RefundStatusTypeTransformer() => _instance ??= const RefundStatusTypeTransformer._();

  const RefundStatusTypeTransformer._();

  String encode(RefundStatus data) => data.value;

  /// Decodes a [dynamic value][data] to a RefundStatus.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  RefundStatus? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'PENDING': return RefundStatus.PENDING;
        case r'PROCESSING': return RefundStatus.PROCESSING;
        case r'REFUNDED': return RefundStatus.REFUNDED;
        case r'REJECTED': return RefundStatus.REJECTED;
        case r'CANCELLED': return RefundStatus.CANCELLED;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [RefundStatusTypeTransformer] instance.
  static RefundStatusTypeTransformer? _instance;
}

