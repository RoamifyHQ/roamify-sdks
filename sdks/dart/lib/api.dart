//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

library roamify.api;

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:collection/collection.dart';
import 'package:http/http.dart';
import 'package:intl/intl.dart';
import 'package:meta/meta.dart';

part 'api_client.dart';
part 'api_helper.dart';
part 'api_exception.dart';
part 'auth/authentication.dart';
part 'auth/api_key_auth.dart';
part 'auth/oauth.dart';
part 'auth/http_basic_auth.dart';
part 'auth/http_bearer_auth.dart';

part 'api/affiliate_api.dart';
part 'api/balance_api.dart';
part 'api/esim_catalog_api.dart';
part 'api/esims_api.dart';
part 'api/exchange_rates_api.dart';
part 'api/health_api.dart';
part 'api/insurance_api.dart';
part 'api/orders_api.dart';
part 'api/refunds_api.dart';
part 'api/vouchers_api.dart';

part 'model/affiliate_country.dart';
part 'model/affiliate_order_event.dart';
part 'model/affiliate_order_event_data.dart';
part 'model/affiliate_order_event_data_order_data.dart';
part 'model/affiliate_order_event_data_order_data_order_items_inner.dart';
part 'model/affiliate_package.dart';
part 'model/affiliate_packages_data.dart';
part 'model/affiliate_packages_response.dart';
part 'model/apn.dart';
part 'model/apply_esim_profile_request.dart';
part 'model/apply_esim_profile_response.dart';
part 'model/apply_insurance_request.dart';
part 'model/balance.dart';
part 'model/balance_response.dart';
part 'model/bulk_refund_data.dart';
part 'model/bulk_refund_entry.dart';
part 'model/bulk_refund_error.dart';
part 'model/bulk_refund_response.dart';
part 'model/bulk_refund_result.dart';
part 'model/bulk_refund_summary.dart';
part 'model/compatible_device.dart';
part 'model/compatible_devices_response.dart';
part 'model/create_bulk_refund_request.dart';
part 'model/create_esim_link_request.dart';
part 'model/create_esim_order_request.dart';
part 'model/create_insurance_order_item.dart';
part 'model/create_insurance_order_request.dart';
part 'model/create_refund_request.dart';
part 'model/create_refund_response.dart';
part 'model/create_top_up_order_request.dart';
part 'model/create_vouchers_data.dart';
part 'model/create_vouchers_request.dart';
part 'model/create_vouchers_response.dart';
part 'model/created_refund_request.dart';
part 'model/currencies_response.dart';
part 'model/currency.dart';
part 'model/error_response.dart';
part 'model/esim.dart';
part 'model/esim_call_info.dart';
part 'model/esim_countries_data.dart';
part 'model/esim_countries_response.dart';
part 'model/esim_country.dart';
part 'model/esim_country_packages.dart';
part 'model/esim_data_info.dart';
part 'model/esim_data_usage.dart';
part 'model/esim_event.dart';
part 'model/esim_events.dart';
part 'model/esim_link.dart';
part 'model/esim_link_response.dart';
part 'model/esim_location.dart';
part 'model/esim_order.dart';
part 'model/esim_order_recovery.dart';
part 'model/esim_order_response.dart';
part 'model/esim_orders_data.dart';
part 'model/esim_orders_response.dart';
part 'model/esim_package.dart';
part 'model/esim_package_socials.dart';
part 'model/esim_packages_data.dart';
part 'model/esim_packages_history_response.dart';
part 'model/esim_packages_response.dart';
part 'model/esim_profile.dart';
part 'model/esim_response.dart';
part 'model/esim_sms_info.dart';
part 'model/esim_status_event.dart';
part 'model/esim_status_event_data.dart';
part 'model/esim_usage.dart';
part 'model/esim_usage_details.dart';
part 'model/esim_usage_details_response.dart';
part 'model/esim_usage_event.dart';
part 'model/esim_usage_event_data.dart';
part 'model/esim_usage_event_data_usage_data.dart';
part 'model/esim_usage_event_data_usage_list_inner.dart';
part 'model/esim_usage_response.dart';
part 'model/esims_by_reference_data.dart';
part 'model/esims_response.dart';
part 'model/exchange_rate.dart';
part 'model/exchange_rates_response.dart';
part 'model/health_response.dart';
part 'model/instant_esim_order.dart';
part 'model/instant_esim_order_error.dart';
part 'model/instant_esim_order_response.dart';
part 'model/insurance_countries_data.dart';
part 'model/insurance_countries_response.dart';
part 'model/insurance_country.dart';
part 'model/insurance_insurer.dart';
part 'model/insurance_order.dart';
part 'model/insurance_order_item.dart';
part 'model/insurance_order_response.dart';
part 'model/insurance_orders_data.dart';
part 'model/insurance_orders_response.dart';
part 'model/insurance_package.dart';
part 'model/insurance_package_response.dart';
part 'model/insurance_packages_data.dart';
part 'model/insurance_packages_response.dart';
part 'model/insurance_policies_data.dart';
part 'model/insurance_policies_response.dart';
part 'model/insurance_policy.dart';
part 'model/insurance_policy_coverage.dart';
part 'model/insurance_policy_document.dart';
part 'model/insurance_policy_response.dart';
part 'model/insurance_product.dart';
part 'model/insurance_requirements.dart';
part 'model/order_item.dart';
part 'model/order_item_input.dart';
part 'model/package_requirements.dart';
part 'model/pagination.dart';
part 'model/partner_balance_event.dart';
part 'model/partner_balance_event_data.dart';
part 'model/refund_error.dart';
part 'model/refund_event.dart';
part 'model/refund_event_data.dart';
part 'model/refund_history_entry.dart';
part 'model/refund_issue.dart';
part 'model/refund_item.dart';
part 'model/refund_reason.dart';
part 'model/refund_request.dart';
part 'model/refund_request_list.dart';
part 'model/refund_request_response.dart';
part 'model/refund_requests_response.dart';
part 'model/refund_status.dart';
part 'model/refund_tracking.dart';
part 'model/refund_transaction.dart';
part 'model/revoke_voucher_response.dart';
part 'model/revoked_voucher.dart';
part 'model/send_esim_sms_request.dart';
part 'model/send_esim_sms_response.dart';
part 'model/signal.dart';
part 'model/social_app_availability.dart';
part 'model/throttle.dart';
part 'model/top_up_package.dart';
part 'model/top_up_package_call.dart';
part 'model/top_up_package_data.dart';
part 'model/top_up_package_sms.dart';
part 'model/top_up_packages_response.dart';
part 'model/voucher.dart';
part 'model/voucher_response.dart';
part 'model/vouchers_data.dart';
part 'model/vouchers_response.dart';
part 'model/webhook_ack.dart';


/// An [ApiClient] instance that uses the default values obtained from
/// the OpenAPI specification file.
var defaultApiClient = ApiClient();

const _delimiters = {'csv': ',', 'ssv': ' ', 'tsv': '\t', 'pipes': '|'};
const _dateEpochMarker = 'epoch';
const _deepEquality = DeepCollectionEquality();
final _dateFormatter = DateFormat('yyyy-MM-dd');
final _regList = RegExp(r'^List<(.*)>$');
final _regSet = RegExp(r'^Set<(.*)>$');
final _regMap = RegExp(r'^Map<String,(.*)>$');

bool _isEpochMarker(String? pattern) => pattern == _dateEpochMarker || pattern == '/$_dateEpochMarker/';
