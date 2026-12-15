//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of roamify.api;

class CreateInsuranceOrderRequest {
  /// Returns a new [CreateInsuranceOrderRequest] instance.
  CreateInsuranceOrderRequest({
    this.items = const [],
    this.referenceId,
  });

  List<CreateInsuranceOrderItem> items;

  /// Your own ID for the order. Must be unique in your account (`409` if reused).
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? referenceId;

  @override
  bool operator ==(Object other) => identical(this, other) || other is CreateInsuranceOrderRequest &&
    _deepEquality.equals(other.items, items) &&
    other.referenceId == referenceId;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (items.hashCode) +
    (referenceId == null ? 0 : referenceId!.hashCode);

  @override
  String toString() => 'CreateInsuranceOrderRequest[items=$items, referenceId=$referenceId]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'items'] = this.items;
    if (this.referenceId != null) {
      json[r'referenceId'] = this.referenceId;
    } else {
      json[r'referenceId'] = null;
    }
    return json;
  }

  /// Returns a new [CreateInsuranceOrderRequest] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static CreateInsuranceOrderRequest? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "CreateInsuranceOrderRequest[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "CreateInsuranceOrderRequest[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return CreateInsuranceOrderRequest(
        items: CreateInsuranceOrderItem.listFromJson(json[r'items']),
        referenceId: mapValueOfType<String>(json, r'referenceId'),
      );
    }
    return null;
  }

  static List<CreateInsuranceOrderRequest> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <CreateInsuranceOrderRequest>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = CreateInsuranceOrderRequest.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, CreateInsuranceOrderRequest> mapFromJson(dynamic json) {
    final map = <String, CreateInsuranceOrderRequest>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = CreateInsuranceOrderRequest.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of CreateInsuranceOrderRequest-objects as value to a dart map
  static Map<String, List<CreateInsuranceOrderRequest>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<CreateInsuranceOrderRequest>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = CreateInsuranceOrderRequest.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'items',
  };
}

