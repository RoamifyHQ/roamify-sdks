//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of roamify.api;

class InsuranceProduct {
  /// Returns a new [InsuranceProduct] instance.
  InsuranceProduct({
    this.id,
    this.name,
    this.slug,
    this.countryName,
    this.countryCode,
    this.countrySlug,
    this.geography,
    this.region,
    this.description,
    this.image,
    this.coverages = const [],
    this.insuredType,
    this.eligibleNationality = const [],
    this.eligibleNationCodes = const [],
    this.benefits = const [],
    this.minPrice,
    this.maxPrice,
    this.packages = const [],
  });

  /// The ID of the insurance product.
  String? id;

  /// The display name of the product.
  String? name;

  /// The URL-friendly form of the product name.
  String? slug;

  /// The full name of the country the product is associated with.
  String? countryName;

  /// The ISO code of the country the product is associated with.
  String? countryCode;

  /// The URL-friendly form of the country name.
  String? countrySlug;

  /// `local`, `regional` or `global`.
  String? geography;

  /// The region the country belongs to.
  String? region;

  /// A description of the product.
  String? description;

  /// The image URL for the product.
  String? image;

  /// The coverage areas included in the product. Provider-defined, treat as opaque display content.
  List<String> coverages;

  /// The type of traveller the product insures.
  String? insuredType;

  /// The nationalities eligible for this product.
  List<String> eligibleNationality;

  /// The ISO codes of the eligible nationalities.
  List<String> eligibleNationCodes;

  /// The benefits included in the product. Provider-defined, treat as opaque display content.
  List<String> benefits;

  /// The lowest package price for this product.
  num? minPrice;

  /// The highest package price for this product.
  num? maxPrice;

  /// The purchasable packages for this product.
  List<InsurancePackage> packages;

  @override
  bool operator ==(Object other) => identical(this, other) || other is InsuranceProduct &&
    other.id == id &&
    other.name == name &&
    other.slug == slug &&
    other.countryName == countryName &&
    other.countryCode == countryCode &&
    other.countrySlug == countrySlug &&
    other.geography == geography &&
    other.region == region &&
    other.description == description &&
    other.image == image &&
    _deepEquality.equals(other.coverages, coverages) &&
    other.insuredType == insuredType &&
    _deepEquality.equals(other.eligibleNationality, eligibleNationality) &&
    _deepEquality.equals(other.eligibleNationCodes, eligibleNationCodes) &&
    _deepEquality.equals(other.benefits, benefits) &&
    other.minPrice == minPrice &&
    other.maxPrice == maxPrice &&
    _deepEquality.equals(other.packages, packages);

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (id == null ? 0 : id!.hashCode) +
    (name == null ? 0 : name!.hashCode) +
    (slug == null ? 0 : slug!.hashCode) +
    (countryName == null ? 0 : countryName!.hashCode) +
    (countryCode == null ? 0 : countryCode!.hashCode) +
    (countrySlug == null ? 0 : countrySlug!.hashCode) +
    (geography == null ? 0 : geography!.hashCode) +
    (region == null ? 0 : region!.hashCode) +
    (description == null ? 0 : description!.hashCode) +
    (image == null ? 0 : image!.hashCode) +
    (coverages.hashCode) +
    (insuredType == null ? 0 : insuredType!.hashCode) +
    (eligibleNationality.hashCode) +
    (eligibleNationCodes.hashCode) +
    (benefits.hashCode) +
    (minPrice == null ? 0 : minPrice!.hashCode) +
    (maxPrice == null ? 0 : maxPrice!.hashCode) +
    (packages.hashCode);

  @override
  String toString() => 'InsuranceProduct[id=$id, name=$name, slug=$slug, countryName=$countryName, countryCode=$countryCode, countrySlug=$countrySlug, geography=$geography, region=$region, description=$description, image=$image, coverages=$coverages, insuredType=$insuredType, eligibleNationality=$eligibleNationality, eligibleNationCodes=$eligibleNationCodes, benefits=$benefits, minPrice=$minPrice, maxPrice=$maxPrice, packages=$packages]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.id != null) {
      json[r'id'] = this.id;
    } else {
      json[r'id'] = null;
    }
    if (this.name != null) {
      json[r'name'] = this.name;
    } else {
      json[r'name'] = null;
    }
    if (this.slug != null) {
      json[r'slug'] = this.slug;
    } else {
      json[r'slug'] = null;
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
    if (this.geography != null) {
      json[r'geography'] = this.geography;
    } else {
      json[r'geography'] = null;
    }
    if (this.region != null) {
      json[r'region'] = this.region;
    } else {
      json[r'region'] = null;
    }
    if (this.description != null) {
      json[r'description'] = this.description;
    } else {
      json[r'description'] = null;
    }
    if (this.image != null) {
      json[r'image'] = this.image;
    } else {
      json[r'image'] = null;
    }
      json[r'coverages'] = this.coverages;
    if (this.insuredType != null) {
      json[r'insuredType'] = this.insuredType;
    } else {
      json[r'insuredType'] = null;
    }
      json[r'eligibleNationality'] = this.eligibleNationality;
      json[r'eligibleNationCodes'] = this.eligibleNationCodes;
      json[r'benefits'] = this.benefits;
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
      json[r'packages'] = this.packages;
    return json;
  }

  /// Returns a new [InsuranceProduct] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static InsuranceProduct? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "InsuranceProduct[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "InsuranceProduct[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return InsuranceProduct(
        id: mapValueOfType<String>(json, r'id'),
        name: mapValueOfType<String>(json, r'name'),
        slug: mapValueOfType<String>(json, r'slug'),
        countryName: mapValueOfType<String>(json, r'countryName'),
        countryCode: mapValueOfType<String>(json, r'countryCode'),
        countrySlug: mapValueOfType<String>(json, r'countrySlug'),
        geography: mapValueOfType<String>(json, r'geography'),
        region: mapValueOfType<String>(json, r'region'),
        description: mapValueOfType<String>(json, r'description'),
        image: mapValueOfType<String>(json, r'image'),
        coverages: json[r'coverages'] is Iterable
            ? (json[r'coverages'] as Iterable).cast<String>().toList(growable: false)
            : const [],
        insuredType: mapValueOfType<String>(json, r'insuredType'),
        eligibleNationality: json[r'eligibleNationality'] is Iterable
            ? (json[r'eligibleNationality'] as Iterable).cast<String>().toList(growable: false)
            : const [],
        eligibleNationCodes: json[r'eligibleNationCodes'] is Iterable
            ? (json[r'eligibleNationCodes'] as Iterable).cast<String>().toList(growable: false)
            : const [],
        benefits: json[r'benefits'] is Iterable
            ? (json[r'benefits'] as Iterable).cast<String>().toList(growable: false)
            : const [],
        minPrice: json[r'minPrice'] == null
            ? null
            : num.parse('${json[r'minPrice']}'),
        maxPrice: json[r'maxPrice'] == null
            ? null
            : num.parse('${json[r'maxPrice']}'),
        packages: InsurancePackage.listFromJson(json[r'packages']),
      );
    }
    return null;
  }

  static List<InsuranceProduct> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <InsuranceProduct>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = InsuranceProduct.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, InsuranceProduct> mapFromJson(dynamic json) {
    final map = <String, InsuranceProduct>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = InsuranceProduct.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of InsuranceProduct-objects as value to a dart map
  static Map<String, List<InsuranceProduct>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<InsuranceProduct>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = InsuranceProduct.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

