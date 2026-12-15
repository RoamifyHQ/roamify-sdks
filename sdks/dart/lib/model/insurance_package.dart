//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of roamify.api;

class InsurancePackage {
  /// Returns a new [InsurancePackage] instance.
  InsurancePackage({
    this.packageId,
    this.package,
    this.provider,
    this.type,
    this.charge,
    this.day,
    this.price,
    this.currency,
    this.requirements,
    this.notes = const [],
  });

  /// The ID you pass to `POST /api/insurance/order`. Always starts with `insurance-`.
  String? packageId;

  /// The display name of the package.
  String? package;

  /// The insurance provider that underwrites the policy.
  String? provider;

  /// The package type.
  String? type;

  /// The charge amount for the package, expressed in `currency`.
  num? charge;

  /// The number of days of coverage the package allows.
  num? day;

  /// The price of the package, expressed in `currency`.
  num? price;

  /// The currency of `price` and `charge`. Always `USD`.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? currency;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  InsuranceRequirements? requirements;

  List<String> notes;

  @override
  bool operator ==(Object other) => identical(this, other) || other is InsurancePackage &&
    other.packageId == packageId &&
    other.package == package &&
    other.provider == provider &&
    other.type == type &&
    other.charge == charge &&
    other.day == day &&
    other.price == price &&
    other.currency == currency &&
    other.requirements == requirements &&
    _deepEquality.equals(other.notes, notes);

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (packageId == null ? 0 : packageId!.hashCode) +
    (package == null ? 0 : package!.hashCode) +
    (provider == null ? 0 : provider!.hashCode) +
    (type == null ? 0 : type!.hashCode) +
    (charge == null ? 0 : charge!.hashCode) +
    (day == null ? 0 : day!.hashCode) +
    (price == null ? 0 : price!.hashCode) +
    (currency == null ? 0 : currency!.hashCode) +
    (requirements == null ? 0 : requirements!.hashCode) +
    (notes.hashCode);

  @override
  String toString() => 'InsurancePackage[packageId=$packageId, package=$package, provider=$provider, type=$type, charge=$charge, day=$day, price=$price, currency=$currency, requirements=$requirements, notes=$notes]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.packageId != null) {
      json[r'packageId'] = this.packageId;
    } else {
      json[r'packageId'] = null;
    }
    if (this.package != null) {
      json[r'package'] = this.package;
    } else {
      json[r'package'] = null;
    }
    if (this.provider != null) {
      json[r'provider'] = this.provider;
    } else {
      json[r'provider'] = null;
    }
    if (this.type != null) {
      json[r'type'] = this.type;
    } else {
      json[r'type'] = null;
    }
    if (this.charge != null) {
      json[r'charge'] = this.charge;
    } else {
      json[r'charge'] = null;
    }
    if (this.day != null) {
      json[r'day'] = this.day;
    } else {
      json[r'day'] = null;
    }
    if (this.price != null) {
      json[r'price'] = this.price;
    } else {
      json[r'price'] = null;
    }
    if (this.currency != null) {
      json[r'currency'] = this.currency;
    } else {
      json[r'currency'] = null;
    }
    if (this.requirements != null) {
      json[r'requirements'] = this.requirements;
    } else {
      json[r'requirements'] = null;
    }
      json[r'notes'] = this.notes;
    return json;
  }

  /// Returns a new [InsurancePackage] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static InsurancePackage? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "InsurancePackage[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "InsurancePackage[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return InsurancePackage(
        packageId: mapValueOfType<String>(json, r'packageId'),
        package: mapValueOfType<String>(json, r'package'),
        provider: mapValueOfType<String>(json, r'provider'),
        type: mapValueOfType<String>(json, r'type'),
        charge: json[r'charge'] == null
            ? null
            : num.parse('${json[r'charge']}'),
        day: json[r'day'] == null
            ? null
            : num.parse('${json[r'day']}'),
        price: json[r'price'] == null
            ? null
            : num.parse('${json[r'price']}'),
        currency: mapValueOfType<String>(json, r'currency'),
        requirements: InsuranceRequirements.fromJson(json[r'requirements']),
        notes: json[r'notes'] is Iterable
            ? (json[r'notes'] as Iterable).cast<String>().toList(growable: false)
            : const [],
      );
    }
    return null;
  }

  static List<InsurancePackage> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <InsurancePackage>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = InsurancePackage.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, InsurancePackage> mapFromJson(dynamic json) {
    final map = <String, InsurancePackage>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = InsurancePackage.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of InsurancePackage-objects as value to a dart map
  static Map<String, List<InsurancePackage>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<InsurancePackage>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = InsurancePackage.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

