//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of roamify.api;

class Signal {
  /// Returns a new [Signal] instance.
  Signal({
    this.code,
    this.name,
    this.networks = const [],
    this.carriers = const [],
  });

  String? code;

  String? name;

  List<String>? networks;

  List<String>? carriers;

  @override
  bool operator ==(Object other) => identical(this, other) || other is Signal &&
    other.code == code &&
    other.name == name &&
    _deepEquality.equals(other.networks, networks) &&
    _deepEquality.equals(other.carriers, carriers);

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (code == null ? 0 : code!.hashCode) +
    (name == null ? 0 : name!.hashCode) +
    (networks == null ? 0 : networks!.hashCode) +
    (carriers == null ? 0 : carriers!.hashCode);

  @override
  String toString() => 'Signal[code=$code, name=$name, networks=$networks, carriers=$carriers]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.code != null) {
      json[r'code'] = this.code;
    } else {
      json[r'code'] = null;
    }
    if (this.name != null) {
      json[r'name'] = this.name;
    } else {
      json[r'name'] = null;
    }
    if (this.networks != null) {
      json[r'networks'] = this.networks;
    } else {
      json[r'networks'] = null;
    }
    if (this.carriers != null) {
      json[r'carriers'] = this.carriers;
    } else {
      json[r'carriers'] = null;
    }
    return json;
  }

  /// Returns a new [Signal] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static Signal? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "Signal[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "Signal[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return Signal(
        code: mapValueOfType<String>(json, r'code'),
        name: mapValueOfType<String>(json, r'name'),
        networks: json[r'networks'] is Iterable
            ? (json[r'networks'] as Iterable).cast<String>().toList(growable: false)
            : const [],
        carriers: json[r'carriers'] is Iterable
            ? (json[r'carriers'] as Iterable).cast<String>().toList(growable: false)
            : const [],
      );
    }
    return null;
  }

  static List<Signal> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <Signal>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = Signal.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, Signal> mapFromJson(dynamic json) {
    final map = <String, Signal>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = Signal.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of Signal-objects as value to a dart map
  static Map<String, List<Signal>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<Signal>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = Signal.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

