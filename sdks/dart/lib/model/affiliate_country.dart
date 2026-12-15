//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of roamify.api;

class AffiliateCountry {
  /// Returns a new [AffiliateCountry] instance.
  AffiliateCountry({
    this.id,
    this.countryName,
    this.countryCode,
    this.region,
    this.packages = const [],
    this.countrySlug,
  });

  String? id;

  /// The name of the country.
  String? countryName;

  String? countryCode;

  String? region;

  /// The packages available for the destination.
  List<AffiliatePackage> packages;

  String? countrySlug;

  @override
  bool operator ==(Object other) => identical(this, other) || other is AffiliateCountry &&
    other.id == id &&
    other.countryName == countryName &&
    other.countryCode == countryCode &&
    other.region == region &&
    _deepEquality.equals(other.packages, packages) &&
    other.countrySlug == countrySlug;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (id == null ? 0 : id!.hashCode) +
    (countryName == null ? 0 : countryName!.hashCode) +
    (countryCode == null ? 0 : countryCode!.hashCode) +
    (region == null ? 0 : region!.hashCode) +
    (packages.hashCode) +
    (countrySlug == null ? 0 : countrySlug!.hashCode);

  @override
  String toString() => 'AffiliateCountry[id=$id, countryName=$countryName, countryCode=$countryCode, region=$region, packages=$packages, countrySlug=$countrySlug]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.id != null) {
      json[r'id'] = this.id;
    } else {
      json[r'id'] = null;
    }
    if (this.countryName != null) {
      json[r'countryName'] = this.countryName;
    } else {
      json[r'countryName'] = null;
    }
    if (this.countryCode != null) {
      json[r'countryCode'] = this.countryCode;
    } else {
      json[r'countryCode'] = null;
    }
    if (this.region != null) {
      json[r'region'] = this.region;
    } else {
      json[r'region'] = null;
    }
      json[r'packages'] = this.packages;
    if (this.countrySlug != null) {
      json[r'countrySlug'] = this.countrySlug;
    } else {
      json[r'countrySlug'] = null;
    }
    return json;
  }

  /// Returns a new [AffiliateCountry] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static AffiliateCountry? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "AffiliateCountry[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "AffiliateCountry[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return AffiliateCountry(
        id: mapValueOfType<String>(json, r'id'),
        countryName: mapValueOfType<String>(json, r'countryName'),
        countryCode: mapValueOfType<String>(json, r'countryCode'),
        region: mapValueOfType<String>(json, r'region'),
        packages: AffiliatePackage.listFromJson(json[r'packages']),
        countrySlug: mapValueOfType<String>(json, r'countrySlug'),
      );
    }
    return null;
  }

  static List<AffiliateCountry> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <AffiliateCountry>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = AffiliateCountry.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, AffiliateCountry> mapFromJson(dynamic json) {
    final map = <String, AffiliateCountry>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = AffiliateCountry.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of AffiliateCountry-objects as value to a dart map
  static Map<String, List<AffiliateCountry>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<AffiliateCountry>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = AffiliateCountry.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

