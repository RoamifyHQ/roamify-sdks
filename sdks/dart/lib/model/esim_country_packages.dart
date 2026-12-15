//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of roamify.api;

class EsimCountryPackages {
  /// Returns a new [EsimCountryPackages] instance.
  EsimCountryPackages({
    this.id,
    this.countryName,
    this.countryCode,
    this.countrySlug,
    this.region,
    this.geography,
    this.minPrice,
    this.maxPrice,
    this.image,
    this.signals = const [],
    this.packages = const [],
  });

  String? id;

  String? countryName;

  String? countryCode;

  String? countrySlug;

  String? region;

  String? geography;

  num? minPrice;

  num? maxPrice;

  String? image;

  List<Signal>? signals;

  List<EsimPackage> packages;

  @override
  bool operator ==(Object other) => identical(this, other) || other is EsimCountryPackages &&
    other.id == id &&
    other.countryName == countryName &&
    other.countryCode == countryCode &&
    other.countrySlug == countrySlug &&
    other.region == region &&
    other.geography == geography &&
    other.minPrice == minPrice &&
    other.maxPrice == maxPrice &&
    other.image == image &&
    _deepEquality.equals(other.signals, signals) &&
    _deepEquality.equals(other.packages, packages);

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (id == null ? 0 : id!.hashCode) +
    (countryName == null ? 0 : countryName!.hashCode) +
    (countryCode == null ? 0 : countryCode!.hashCode) +
    (countrySlug == null ? 0 : countrySlug!.hashCode) +
    (region == null ? 0 : region!.hashCode) +
    (geography == null ? 0 : geography!.hashCode) +
    (minPrice == null ? 0 : minPrice!.hashCode) +
    (maxPrice == null ? 0 : maxPrice!.hashCode) +
    (image == null ? 0 : image!.hashCode) +
    (signals == null ? 0 : signals!.hashCode) +
    (packages.hashCode);

  @override
  String toString() => 'EsimCountryPackages[id=$id, countryName=$countryName, countryCode=$countryCode, countrySlug=$countrySlug, region=$region, geography=$geography, minPrice=$minPrice, maxPrice=$maxPrice, image=$image, signals=$signals, packages=$packages]';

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
    if (this.countrySlug != null) {
      json[r'countrySlug'] = this.countrySlug;
    } else {
      json[r'countrySlug'] = null;
    }
    if (this.region != null) {
      json[r'region'] = this.region;
    } else {
      json[r'region'] = null;
    }
    if (this.geography != null) {
      json[r'geography'] = this.geography;
    } else {
      json[r'geography'] = null;
    }
    if (this.minPrice != null) {
      json[r'minPrice'] = this.minPrice;
    } else {
      json[r'minPrice'] = null;
    }
    if (this.maxPrice != null) {
      json[r'maxPrice'] = this.maxPrice;
    } else {
      json[r'maxPrice'] = null;
    }
    if (this.image != null) {
      json[r'image'] = this.image;
    } else {
      json[r'image'] = null;
    }
    if (this.signals != null) {
      json[r'signals'] = this.signals;
    } else {
      json[r'signals'] = null;
    }
      json[r'packages'] = this.packages;
    return json;
  }

  /// Returns a new [EsimCountryPackages] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EsimCountryPackages? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "EsimCountryPackages[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "EsimCountryPackages[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EsimCountryPackages(
        id: mapValueOfType<String>(json, r'id'),
        countryName: mapValueOfType<String>(json, r'countryName'),
        countryCode: mapValueOfType<String>(json, r'countryCode'),
        countrySlug: mapValueOfType<String>(json, r'countrySlug'),
        region: mapValueOfType<String>(json, r'region'),
        geography: mapValueOfType<String>(json, r'geography'),
        minPrice: json[r'minPrice'] == null
            ? null
            : num.parse('${json[r'minPrice']}'),
        maxPrice: json[r'maxPrice'] == null
            ? null
            : num.parse('${json[r'maxPrice']}'),
        image: mapValueOfType<String>(json, r'image'),
        signals: Signal.listFromJson(json[r'signals']),
        packages: EsimPackage.listFromJson(json[r'packages']),
      );
    }
    return null;
  }

  static List<EsimCountryPackages> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <EsimCountryPackages>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EsimCountryPackages.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EsimCountryPackages> mapFromJson(dynamic json) {
    final map = <String, EsimCountryPackages>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EsimCountryPackages.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EsimCountryPackages-objects as value to a dart map
  static Map<String, List<EsimCountryPackages>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<EsimCountryPackages>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EsimCountryPackages.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

