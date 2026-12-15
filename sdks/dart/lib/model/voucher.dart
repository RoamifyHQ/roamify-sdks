//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of roamify.api;

class Voucher {
  /// Returns a new [Voucher] instance.
  Voucher({
    this.id,
    this.code,
    this.redeemUrl,
    this.status,
    this.referenceId,
    this.packageId,
    this.package,
    this.destination,
    this.price,
    this.currency,
    this.esimId,
    this.orderId,
    this.notes,
    this.redeemedAt,
    this.createdAt,
    this.updatedAt,
  });

  /// The ID of the voucher. Use it with Get Voucher and Revoke Voucher.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? id;

  /// The 12-character redemption code. This is what you hand to your customer.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? code;

  /// The redemption link, `https://www.getroamify.com/voucher/{code}`.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? redeemUrl;

  /// `ACTIVE`, `REDEEMED` or `CANCELLED`.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? status;

  /// The reference ID of the batch this voucher was minted in, or an empty string.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? referenceId;

  /// The ID of the eSIM package the voucher is worth.
  String? packageId;

  /// The display name of the package, for example `1 GB - 365 Days`.
  String? package;

  /// The country or region the package covers.
  String? destination;

  /// The price of the package.
  num? price;

  /// The currency of `price`. Always `USD`.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? currency;

  /// The ID of the eSIM backing this voucher.
  String? esimId;

  /// The ID of the order the eSIM was created under.
  String? orderId;

  /// The note you stored on the batch, or an empty string.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? notes;

  /// The Unix timestamp of redemption, or `null` if the voucher has not been redeemed.
  num? redeemedAt;

  /// The Unix timestamp of when the voucher was created.
  num? createdAt;

  /// The Unix timestamp of when the voucher was last updated.
  num? updatedAt;

  @override
  bool operator ==(Object other) => identical(this, other) || other is Voucher &&
    other.id == id &&
    other.code == code &&
    other.redeemUrl == redeemUrl &&
    other.status == status &&
    other.referenceId == referenceId &&
    other.packageId == packageId &&
    other.package == package &&
    other.destination == destination &&
    other.price == price &&
    other.currency == currency &&
    other.esimId == esimId &&
    other.orderId == orderId &&
    other.notes == notes &&
    other.redeemedAt == redeemedAt &&
    other.createdAt == createdAt &&
    other.updatedAt == updatedAt;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (id == null ? 0 : id!.hashCode) +
    (code == null ? 0 : code!.hashCode) +
    (redeemUrl == null ? 0 : redeemUrl!.hashCode) +
    (status == null ? 0 : status!.hashCode) +
    (referenceId == null ? 0 : referenceId!.hashCode) +
    (packageId == null ? 0 : packageId!.hashCode) +
    (package == null ? 0 : package!.hashCode) +
    (destination == null ? 0 : destination!.hashCode) +
    (price == null ? 0 : price!.hashCode) +
    (currency == null ? 0 : currency!.hashCode) +
    (esimId == null ? 0 : esimId!.hashCode) +
    (orderId == null ? 0 : orderId!.hashCode) +
    (notes == null ? 0 : notes!.hashCode) +
    (redeemedAt == null ? 0 : redeemedAt!.hashCode) +
    (createdAt == null ? 0 : createdAt!.hashCode) +
    (updatedAt == null ? 0 : updatedAt!.hashCode);

  @override
  String toString() => 'Voucher[id=$id, code=$code, redeemUrl=$redeemUrl, status=$status, referenceId=$referenceId, packageId=$packageId, package=$package, destination=$destination, price=$price, currency=$currency, esimId=$esimId, orderId=$orderId, notes=$notes, redeemedAt=$redeemedAt, createdAt=$createdAt, updatedAt=$updatedAt]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.id != null) {
      json[r'id'] = this.id;
    } else {
      json[r'id'] = null;
    }
    if (this.code != null) {
      json[r'code'] = this.code;
    } else {
      json[r'code'] = null;
    }
    if (this.redeemUrl != null) {
      json[r'redeemUrl'] = this.redeemUrl;
    } else {
      json[r'redeemUrl'] = null;
    }
    if (this.status != null) {
      json[r'status'] = this.status;
    } else {
      json[r'status'] = null;
    }
    if (this.referenceId != null) {
      json[r'referenceId'] = this.referenceId;
    } else {
      json[r'referenceId'] = null;
    }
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
    if (this.destination != null) {
      json[r'destination'] = this.destination;
    } else {
      json[r'destination'] = null;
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
    if (this.esimId != null) {
      json[r'esimId'] = this.esimId;
    } else {
      json[r'esimId'] = null;
    }
    if (this.orderId != null) {
      json[r'orderId'] = this.orderId;
    } else {
      json[r'orderId'] = null;
    }
    if (this.notes != null) {
      json[r'notes'] = this.notes;
    } else {
      json[r'notes'] = null;
    }
    if (this.redeemedAt != null) {
      json[r'redeemedAt'] = this.redeemedAt;
    } else {
      json[r'redeemedAt'] = null;
    }
    if (this.createdAt != null) {
      json[r'createdAt'] = this.createdAt;
    } else {
      json[r'createdAt'] = null;
    }
    if (this.updatedAt != null) {
      json[r'updatedAt'] = this.updatedAt;
    } else {
      json[r'updatedAt'] = null;
    }
    return json;
  }

  /// Returns a new [Voucher] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static Voucher? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "Voucher[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "Voucher[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return Voucher(
        id: mapValueOfType<String>(json, r'id'),
        code: mapValueOfType<String>(json, r'code'),
        redeemUrl: mapValueOfType<String>(json, r'redeemUrl'),
        status: mapValueOfType<String>(json, r'status'),
        referenceId: mapValueOfType<String>(json, r'referenceId'),
        packageId: mapValueOfType<String>(json, r'packageId'),
        package: mapValueOfType<String>(json, r'package'),
        destination: mapValueOfType<String>(json, r'destination'),
        price: json[r'price'] == null
            ? null
            : num.parse('${json[r'price']}'),
        currency: mapValueOfType<String>(json, r'currency'),
        esimId: mapValueOfType<String>(json, r'esimId'),
        orderId: mapValueOfType<String>(json, r'orderId'),
        notes: mapValueOfType<String>(json, r'notes'),
        redeemedAt: json[r'redeemedAt'] == null
            ? null
            : num.parse('${json[r'redeemedAt']}'),
        createdAt: json[r'createdAt'] == null
            ? null
            : num.parse('${json[r'createdAt']}'),
        updatedAt: json[r'updatedAt'] == null
            ? null
            : num.parse('${json[r'updatedAt']}'),
      );
    }
    return null;
  }

  static List<Voucher> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <Voucher>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = Voucher.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, Voucher> mapFromJson(dynamic json) {
    final map = <String, Voucher>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = Voucher.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of Voucher-objects as value to a dart map
  static Map<String, List<Voucher>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<Voucher>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = Voucher.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

