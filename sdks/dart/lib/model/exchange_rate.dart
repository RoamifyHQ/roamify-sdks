//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of roamify.api;

class ExchangeRate {
  /// Returns a new [ExchangeRate] instance.
  ExchangeRate({
    this.source_,
    this.target,
    this.rate,
    this.datetime,
  });

  /// Source currency code.
  String? source_;

  /// Target currency code.
  String? target;

  /// How many units of `target` one unit of `source` buys.
  num? rate;

  /// The time the rate applies to, for example `2023-01-01T00:00:00+0000`.
  String? datetime;

  @override
  bool operator ==(Object other) => identical(this, other) || other is ExchangeRate &&
    other.source_ == source_ &&
    other.target == target &&
    other.rate == rate &&
    other.datetime == datetime;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (source_ == null ? 0 : source_!.hashCode) +
    (target == null ? 0 : target!.hashCode) +
    (rate == null ? 0 : rate!.hashCode) +
    (datetime == null ? 0 : datetime!.hashCode);

  @override
  String toString() => 'ExchangeRate[source_=$source_, target=$target, rate=$rate, datetime=$datetime]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.source_ != null) {
      json[r'source'] = this.source_;
    } else {
      json[r'source'] = null;
    }
    if (this.target != null) {
      json[r'target'] = this.target;
    } else {
      json[r'target'] = null;
    }
    if (this.rate != null) {
      json[r'rate'] = this.rate;
    } else {
      json[r'rate'] = null;
    }
    if (this.datetime != null) {
      json[r'datetime'] = this.datetime;
    } else {
      json[r'datetime'] = null;
    }
    return json;
  }

  /// Returns a new [ExchangeRate] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static ExchangeRate? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "ExchangeRate[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "ExchangeRate[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return ExchangeRate(
        source_: mapValueOfType<String>(json, r'source'),
        target: mapValueOfType<String>(json, r'target'),
        rate: json[r'rate'] == null
            ? null
            : num.parse('${json[r'rate']}'),
        datetime: mapValueOfType<String>(json, r'datetime'),
      );
    }
    return null;
  }

  static List<ExchangeRate> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <ExchangeRate>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ExchangeRate.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, ExchangeRate> mapFromJson(dynamic json) {
    final map = <String, ExchangeRate>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = ExchangeRate.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of ExchangeRate-objects as value to a dart map
  static Map<String, List<ExchangeRate>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<ExchangeRate>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = ExchangeRate.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

