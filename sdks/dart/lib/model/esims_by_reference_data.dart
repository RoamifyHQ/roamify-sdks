//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of roamify.api;

class EsimsByReferenceData {
  /// Returns a new [EsimsByReferenceData] instance.
  EsimsByReferenceData({
    this.esims = const [],
  });

  List<Esim> esims;

  @override
  bool operator ==(Object other) => identical(this, other) || other is EsimsByReferenceData &&
    _deepEquality.equals(other.esims, esims);

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (esims.hashCode);

  @override
  String toString() => 'EsimsByReferenceData[esims=$esims]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'esims'] = this.esims;
    return json;
  }

  /// Returns a new [EsimsByReferenceData] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EsimsByReferenceData? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "EsimsByReferenceData[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "EsimsByReferenceData[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EsimsByReferenceData(
        esims: Esim.listFromJson(json[r'esims']),
      );
    }
    return null;
  }

  static List<EsimsByReferenceData> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <EsimsByReferenceData>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EsimsByReferenceData.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EsimsByReferenceData> mapFromJson(dynamic json) {
    final map = <String, EsimsByReferenceData>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EsimsByReferenceData.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EsimsByReferenceData-objects as value to a dart map
  static Map<String, List<EsimsByReferenceData>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<EsimsByReferenceData>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EsimsByReferenceData.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

