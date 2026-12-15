//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of roamify.api;

class RefundRequestList {
  /// Returns a new [RefundRequestList] instance.
  RefundRequestList({
    this.items = const [],
    this.nextCursor,
  });

  List<RefundRequest> items;

  /// Send it back as `cursor` to get the next page. `null` on the last page.
  String? nextCursor;

  @override
  bool operator ==(Object other) => identical(this, other) || other is RefundRequestList &&
    _deepEquality.equals(other.items, items) &&
    other.nextCursor == nextCursor;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (items.hashCode) +
    (nextCursor == null ? 0 : nextCursor!.hashCode);

  @override
  String toString() => 'RefundRequestList[items=$items, nextCursor=$nextCursor]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'items'] = this.items;
    if (this.nextCursor != null) {
      json[r'nextCursor'] = this.nextCursor;
    } else {
      json[r'nextCursor'] = null;
    }
    return json;
  }

  /// Returns a new [RefundRequestList] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static RefundRequestList? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "RefundRequestList[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "RefundRequestList[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return RefundRequestList(
        items: RefundRequest.listFromJson(json[r'items']),
        nextCursor: mapValueOfType<String>(json, r'nextCursor'),
      );
    }
    return null;
  }

  static List<RefundRequestList> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <RefundRequestList>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RefundRequestList.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, RefundRequestList> mapFromJson(dynamic json) {
    final map = <String, RefundRequestList>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = RefundRequestList.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of RefundRequestList-objects as value to a dart map
  static Map<String, List<RefundRequestList>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<RefundRequestList>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = RefundRequestList.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

