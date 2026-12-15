//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of roamify.api;

class CreateVouchersRequest {
  /// Returns a new [CreateVouchersRequest] instance.
  CreateVouchersRequest({
    required this.packageId,
    this.quantity = 1,
    this.referenceId,
    this.notes,
  });

  /// The ID of the eSIM package to mint vouchers for. It must be one of the packages your API key is allowed to mint.
  String packageId;

  /// How many vouchers to mint. A whole number between 1 and 10.
  ///
  /// Minimum value: 1
  /// Maximum value: 10
  int quantity;

  /// Your own identifier for this batch. It must not have been used for a previous batch.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? referenceId;

  /// A free-text note stored on every voucher in the batch. May be an empty string.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? notes;

  @override
  bool operator ==(Object other) => identical(this, other) || other is CreateVouchersRequest &&
    other.packageId == packageId &&
    other.quantity == quantity &&
    other.referenceId == referenceId &&
    other.notes == notes;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (packageId.hashCode) +
    (quantity.hashCode) +
    (referenceId == null ? 0 : referenceId!.hashCode) +
    (notes == null ? 0 : notes!.hashCode);

  @override
  String toString() => 'CreateVouchersRequest[packageId=$packageId, quantity=$quantity, referenceId=$referenceId, notes=$notes]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'packageId'] = this.packageId;
      json[r'quantity'] = this.quantity;
    if (this.referenceId != null) {
      json[r'referenceId'] = this.referenceId;
    } else {
      json[r'referenceId'] = null;
    }
    if (this.notes != null) {
      json[r'notes'] = this.notes;
    } else {
      json[r'notes'] = null;
    }
    return json;
  }

  /// Returns a new [CreateVouchersRequest] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static CreateVouchersRequest? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "CreateVouchersRequest[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "CreateVouchersRequest[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return CreateVouchersRequest(
        packageId: mapValueOfType<String>(json, r'packageId')!,
        quantity: mapValueOfType<int>(json, r'quantity') ?? 1,
        referenceId: mapValueOfType<String>(json, r'referenceId'),
        notes: mapValueOfType<String>(json, r'notes'),
      );
    }
    return null;
  }

  static List<CreateVouchersRequest> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <CreateVouchersRequest>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = CreateVouchersRequest.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, CreateVouchersRequest> mapFromJson(dynamic json) {
    final map = <String, CreateVouchersRequest>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = CreateVouchersRequest.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of CreateVouchersRequest-objects as value to a dart map
  static Map<String, List<CreateVouchersRequest>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<CreateVouchersRequest>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = CreateVouchersRequest.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'packageId',
  };
}

