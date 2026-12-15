//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of roamify.api;

class CreateBulkRefundRequest {
  /// Returns a new [CreateBulkRefundRequest] instance.
  CreateBulkRefundRequest({
    required this.productType,
    this.refunds = const [],
  });

  /// What is refunded. Only `esim` is supported for now. It applies to every entry.
  String productType;

  /// Between 1 and 20 entries.
  List<BulkRefundEntry> refunds;

  @override
  bool operator ==(Object other) => identical(this, other) || other is CreateBulkRefundRequest &&
    other.productType == productType &&
    _deepEquality.equals(other.refunds, refunds);

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (productType.hashCode) +
    (refunds.hashCode);

  @override
  String toString() => 'CreateBulkRefundRequest[productType=$productType, refunds=$refunds]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'productType'] = this.productType;
      json[r'refunds'] = this.refunds;
    return json;
  }

  /// Returns a new [CreateBulkRefundRequest] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static CreateBulkRefundRequest? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "CreateBulkRefundRequest[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "CreateBulkRefundRequest[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return CreateBulkRefundRequest(
        productType: mapValueOfType<String>(json, r'productType')!,
        refunds: BulkRefundEntry.listFromJson(json[r'refunds']),
      );
    }
    return null;
  }

  static List<CreateBulkRefundRequest> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <CreateBulkRefundRequest>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = CreateBulkRefundRequest.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, CreateBulkRefundRequest> mapFromJson(dynamic json) {
    final map = <String, CreateBulkRefundRequest>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = CreateBulkRefundRequest.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of CreateBulkRefundRequest-objects as value to a dart map
  static Map<String, List<CreateBulkRefundRequest>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<CreateBulkRefundRequest>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = CreateBulkRefundRequest.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'productType',
    'refunds',
  };
}

