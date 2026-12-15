//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of roamify.api;

class AffiliatePackage {
  /// Returns a new [AffiliatePackage] instance.
  AffiliatePackage({
    this.id,
    this.name,
    this.price,
    this.validity,
    this.plan,
    this.dataAmount,
    this.dataUnit,
    this.data,
    this.isUnlimited,
    this.isActivated,
    this.withKyc,
    this.withTopUp,
    this.withSMS,
    this.withCall,
    this.withHotspot,
    this.smsUnit,
    this.callUnit,
    this.smsLabel,
    this.callLabel,
    this.smsAmount,
    this.callAmount,
    this.coverages = const [],
    this.networks = const [],
    this.signals = const [],
    this.link,
    this.planLink,
    this.prices = const {},
    this.withThrottle,
    this.throttle,
    this.sms,
    this.call,
  });

  String? id;

  String? name;

  num? price;

  num? validity;

  String? plan;

  num? dataAmount;

  String? dataUnit;

  String? data;

  bool? isUnlimited;

  bool? isActivated;

  bool? withKyc;

  bool? withTopUp;

  bool? withSMS;

  bool? withCall;

  bool? withHotspot;

  String? smsUnit;

  String? callUnit;

  String? smsLabel;

  String? callLabel;

  num? smsAmount;

  num? callAmount;

  List<String> coverages;

  List<String> networks;

  List<Signal>? signals;

  /// The referral link for the package, which includes your unique identifier.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? link;

  /// Your referral link to the package's own page on getroamify.com.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? planLink;

  /// Price in each supported currency, keyed by currency code (only `USD` if rates are unavailable).
  Map<String, num> prices;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? withThrottle;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  Throttle? throttle;

  /// SMS label. Only when `withSMS` is `true`.
  String? sms;

  /// Call label. Only when `withCall` is `true`.
  String? call;

  @override
  bool operator ==(Object other) => identical(this, other) || other is AffiliatePackage &&
    other.id == id &&
    other.name == name &&
    other.price == price &&
    other.validity == validity &&
    other.plan == plan &&
    other.dataAmount == dataAmount &&
    other.dataUnit == dataUnit &&
    other.data == data &&
    other.isUnlimited == isUnlimited &&
    other.isActivated == isActivated &&
    other.withKyc == withKyc &&
    other.withTopUp == withTopUp &&
    other.withSMS == withSMS &&
    other.withCall == withCall &&
    other.withHotspot == withHotspot &&
    other.smsUnit == smsUnit &&
    other.callUnit == callUnit &&
    other.smsLabel == smsLabel &&
    other.callLabel == callLabel &&
    other.smsAmount == smsAmount &&
    other.callAmount == callAmount &&
    _deepEquality.equals(other.coverages, coverages) &&
    _deepEquality.equals(other.networks, networks) &&
    _deepEquality.equals(other.signals, signals) &&
    other.link == link &&
    other.planLink == planLink &&
    _deepEquality.equals(other.prices, prices) &&
    other.withThrottle == withThrottle &&
    other.throttle == throttle &&
    other.sms == sms &&
    other.call == call;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (id == null ? 0 : id!.hashCode) +
    (name == null ? 0 : name!.hashCode) +
    (price == null ? 0 : price!.hashCode) +
    (validity == null ? 0 : validity!.hashCode) +
    (plan == null ? 0 : plan!.hashCode) +
    (dataAmount == null ? 0 : dataAmount!.hashCode) +
    (dataUnit == null ? 0 : dataUnit!.hashCode) +
    (data == null ? 0 : data!.hashCode) +
    (isUnlimited == null ? 0 : isUnlimited!.hashCode) +
    (isActivated == null ? 0 : isActivated!.hashCode) +
    (withKyc == null ? 0 : withKyc!.hashCode) +
    (withTopUp == null ? 0 : withTopUp!.hashCode) +
    (withSMS == null ? 0 : withSMS!.hashCode) +
    (withCall == null ? 0 : withCall!.hashCode) +
    (withHotspot == null ? 0 : withHotspot!.hashCode) +
    (smsUnit == null ? 0 : smsUnit!.hashCode) +
    (callUnit == null ? 0 : callUnit!.hashCode) +
    (smsLabel == null ? 0 : smsLabel!.hashCode) +
    (callLabel == null ? 0 : callLabel!.hashCode) +
    (smsAmount == null ? 0 : smsAmount!.hashCode) +
    (callAmount == null ? 0 : callAmount!.hashCode) +
    (coverages.hashCode) +
    (networks.hashCode) +
    (signals == null ? 0 : signals!.hashCode) +
    (link == null ? 0 : link!.hashCode) +
    (planLink == null ? 0 : planLink!.hashCode) +
    (prices.hashCode) +
    (withThrottle == null ? 0 : withThrottle!.hashCode) +
    (throttle == null ? 0 : throttle!.hashCode) +
    (sms == null ? 0 : sms!.hashCode) +
    (call == null ? 0 : call!.hashCode);

  @override
  String toString() => 'AffiliatePackage[id=$id, name=$name, price=$price, validity=$validity, plan=$plan, dataAmount=$dataAmount, dataUnit=$dataUnit, data=$data, isUnlimited=$isUnlimited, isActivated=$isActivated, withKyc=$withKyc, withTopUp=$withTopUp, withSMS=$withSMS, withCall=$withCall, withHotspot=$withHotspot, smsUnit=$smsUnit, callUnit=$callUnit, smsLabel=$smsLabel, callLabel=$callLabel, smsAmount=$smsAmount, callAmount=$callAmount, coverages=$coverages, networks=$networks, signals=$signals, link=$link, planLink=$planLink, prices=$prices, withThrottle=$withThrottle, throttle=$throttle, sms=$sms, call=$call]';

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
    if (this.price != null) {
      json[r'price'] = this.price;
    } else {
      json[r'price'] = null;
    }
    if (this.validity != null) {
      json[r'validity'] = this.validity;
    } else {
      json[r'validity'] = null;
    }
    if (this.plan != null) {
      json[r'plan'] = this.plan;
    } else {
      json[r'plan'] = null;
    }
    if (this.dataAmount != null) {
      json[r'dataAmount'] = this.dataAmount;
    } else {
      json[r'dataAmount'] = null;
    }
    if (this.dataUnit != null) {
      json[r'dataUnit'] = this.dataUnit;
    } else {
      json[r'dataUnit'] = null;
    }
    if (this.data != null) {
      json[r'data'] = this.data;
    } else {
      json[r'data'] = null;
    }
    if (this.isUnlimited != null) {
      json[r'isUnlimited'] = this.isUnlimited;
    } else {
      json[r'isUnlimited'] = null;
    }
    if (this.isActivated != null) {
      json[r'isActivated'] = this.isActivated;
    } else {
      json[r'isActivated'] = null;
    }
    if (this.withKyc != null) {
      json[r'withKyc'] = this.withKyc;
    } else {
      json[r'withKyc'] = null;
    }
    if (this.withTopUp != null) {
      json[r'withTopUp'] = this.withTopUp;
    } else {
      json[r'withTopUp'] = null;
    }
    if (this.withSMS != null) {
      json[r'withSMS'] = this.withSMS;
    } else {
      json[r'withSMS'] = null;
    }
    if (this.withCall != null) {
      json[r'withCall'] = this.withCall;
    } else {
      json[r'withCall'] = null;
    }
    if (this.withHotspot != null) {
      json[r'withHotspot'] = this.withHotspot;
    } else {
      json[r'withHotspot'] = null;
    }
    if (this.smsUnit != null) {
      json[r'smsUnit'] = this.smsUnit;
    } else {
      json[r'smsUnit'] = null;
    }
    if (this.callUnit != null) {
      json[r'callUnit'] = this.callUnit;
    } else {
      json[r'callUnit'] = null;
    }
    if (this.smsLabel != null) {
      json[r'smsLabel'] = this.smsLabel;
    } else {
      json[r'smsLabel'] = null;
    }
    if (this.callLabel != null) {
      json[r'callLabel'] = this.callLabel;
    } else {
      json[r'callLabel'] = null;
    }
    if (this.smsAmount != null) {
      json[r'smsAmount'] = this.smsAmount;
    } else {
      json[r'smsAmount'] = null;
    }
    if (this.callAmount != null) {
      json[r'callAmount'] = this.callAmount;
    } else {
      json[r'callAmount'] = null;
    }
      json[r'coverages'] = this.coverages;
      json[r'networks'] = this.networks;
    if (this.signals != null) {
      json[r'signals'] = this.signals;
    } else {
      json[r'signals'] = null;
    }
    if (this.link != null) {
      json[r'link'] = this.link;
    } else {
      json[r'link'] = null;
    }
    if (this.planLink != null) {
      json[r'planLink'] = this.planLink;
    } else {
      json[r'planLink'] = null;
    }
      json[r'prices'] = this.prices;
    if (this.withThrottle != null) {
      json[r'withThrottle'] = this.withThrottle;
    } else {
      json[r'withThrottle'] = null;
    }
    if (this.throttle != null) {
      json[r'throttle'] = this.throttle;
    } else {
      json[r'throttle'] = null;
    }
    if (this.sms != null) {
      json[r'sms'] = this.sms;
    } else {
      json[r'sms'] = null;
    }
    if (this.call != null) {
      json[r'call'] = this.call;
    } else {
      json[r'call'] = null;
    }
    return json;
  }

  /// Returns a new [AffiliatePackage] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static AffiliatePackage? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "AffiliatePackage[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "AffiliatePackage[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return AffiliatePackage(
        id: mapValueOfType<String>(json, r'id'),
        name: mapValueOfType<String>(json, r'name'),
        price: json[r'price'] == null
            ? null
            : num.parse('${json[r'price']}'),
        validity: json[r'validity'] == null
            ? null
            : num.parse('${json[r'validity']}'),
        plan: mapValueOfType<String>(json, r'plan'),
        dataAmount: json[r'dataAmount'] == null
            ? null
            : num.parse('${json[r'dataAmount']}'),
        dataUnit: mapValueOfType<String>(json, r'dataUnit'),
        data: mapValueOfType<String>(json, r'data'),
        isUnlimited: mapValueOfType<bool>(json, r'isUnlimited'),
        isActivated: mapValueOfType<bool>(json, r'isActivated'),
        withKyc: mapValueOfType<bool>(json, r'withKyc'),
        withTopUp: mapValueOfType<bool>(json, r'withTopUp'),
        withSMS: mapValueOfType<bool>(json, r'withSMS'),
        withCall: mapValueOfType<bool>(json, r'withCall'),
        withHotspot: mapValueOfType<bool>(json, r'withHotspot'),
        smsUnit: mapValueOfType<String>(json, r'smsUnit'),
        callUnit: mapValueOfType<String>(json, r'callUnit'),
        smsLabel: mapValueOfType<String>(json, r'smsLabel'),
        callLabel: mapValueOfType<String>(json, r'callLabel'),
        smsAmount: json[r'smsAmount'] == null
            ? null
            : num.parse('${json[r'smsAmount']}'),
        callAmount: json[r'callAmount'] == null
            ? null
            : num.parse('${json[r'callAmount']}'),
        coverages: json[r'coverages'] is Iterable
            ? (json[r'coverages'] as Iterable).cast<String>().toList(growable: false)
            : const [],
        networks: json[r'networks'] is Iterable
            ? (json[r'networks'] as Iterable).cast<String>().toList(growable: false)
            : const [],
        signals: Signal.listFromJson(json[r'signals']),
        link: mapValueOfType<String>(json, r'link'),
        planLink: mapValueOfType<String>(json, r'planLink'),
        prices: mapCastOfType<String, num>(json, r'prices') ?? const {},
        withThrottle: mapValueOfType<bool>(json, r'withThrottle'),
        throttle: Throttle.fromJson(json[r'throttle']),
        sms: mapValueOfType<String>(json, r'sms'),
        call: mapValueOfType<String>(json, r'call'),
      );
    }
    return null;
  }

  static List<AffiliatePackage> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <AffiliatePackage>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = AffiliatePackage.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, AffiliatePackage> mapFromJson(dynamic json) {
    final map = <String, AffiliatePackage>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = AffiliatePackage.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of AffiliatePackage-objects as value to a dart map
  static Map<String, List<AffiliatePackage>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<AffiliatePackage>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = AffiliatePackage.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

