//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of roamify.api;

/// Why you are asking for the refund. `UNABLE_TO_INSTALL`: the eSIM could not be installed or activated on the device. `NO_CONNECTIVITY`: installed but no data connection at the destination. `WRONG_PACKAGE`: the wrong destination or data plan was purchased. `DUPLICATE_PURCHASE`: purchased more than once by mistake. `TRIP_CANCELLED`: the trip was cancelled or changed. `DEVICE_NOT_COMPATIBLE`: the device does not support eSIM or is locked. `CUSTOMER_REQUEST`: the customer changed their mind. `OTHER`: anything else; `notes` of at least 10 characters are required.
class RefundReason {
  /// Instantiate a new enum with the provided [value].
  const RefundReason._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const UNABLE_TO_INSTALL = RefundReason._(r'UNABLE_TO_INSTALL');
  static const NO_CONNECTIVITY = RefundReason._(r'NO_CONNECTIVITY');
  static const WRONG_PACKAGE = RefundReason._(r'WRONG_PACKAGE');
  static const DUPLICATE_PURCHASE = RefundReason._(r'DUPLICATE_PURCHASE');
  static const TRIP_CANCELLED = RefundReason._(r'TRIP_CANCELLED');
  static const DEVICE_NOT_COMPATIBLE = RefundReason._(r'DEVICE_NOT_COMPATIBLE');
  static const CUSTOMER_REQUEST = RefundReason._(r'CUSTOMER_REQUEST');
  static const OTHER = RefundReason._(r'OTHER');

  /// List of all possible values in this [enum][RefundReason].
  static const values = <RefundReason>[
    UNABLE_TO_INSTALL,
    NO_CONNECTIVITY,
    WRONG_PACKAGE,
    DUPLICATE_PURCHASE,
    TRIP_CANCELLED,
    DEVICE_NOT_COMPATIBLE,
    CUSTOMER_REQUEST,
    OTHER,
  ];

  static RefundReason? fromJson(dynamic value) => RefundReasonTypeTransformer().decode(value);

  static List<RefundReason> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <RefundReason>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RefundReason.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [RefundReason] to String,
/// and [decode] dynamic data back to [RefundReason].
class RefundReasonTypeTransformer {
  factory RefundReasonTypeTransformer() => _instance ??= const RefundReasonTypeTransformer._();

  const RefundReasonTypeTransformer._();

  String encode(RefundReason data) => data.value;

  /// Decodes a [dynamic value][data] to a RefundReason.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  RefundReason? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'UNABLE_TO_INSTALL': return RefundReason.UNABLE_TO_INSTALL;
        case r'NO_CONNECTIVITY': return RefundReason.NO_CONNECTIVITY;
        case r'WRONG_PACKAGE': return RefundReason.WRONG_PACKAGE;
        case r'DUPLICATE_PURCHASE': return RefundReason.DUPLICATE_PURCHASE;
        case r'TRIP_CANCELLED': return RefundReason.TRIP_CANCELLED;
        case r'DEVICE_NOT_COMPATIBLE': return RefundReason.DEVICE_NOT_COMPATIBLE;
        case r'CUSTOMER_REQUEST': return RefundReason.CUSTOMER_REQUEST;
        case r'OTHER': return RefundReason.OTHER;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [RefundReasonTypeTransformer] instance.
  static RefundReasonTypeTransformer? _instance;
}

