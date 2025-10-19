import 'dart:convert';

import 'package:flutter/foundation.dart';

import '/flutter_flow/flutter_flow_util.dart';
import 'api_manager.dart';

export 'api_manager.dart' show ApiCallResponse;

const _kPrivateApiFunctionName = 'ffPrivateApiCall';

/// Start Wilayah Id Group Code

class WilayahIdGroup {
  static String getBaseUrl() => 'https://wilayah.id/api';
  static Map<String, String> headers = {};
  static ProvinsiCall provinsiCall = ProvinsiCall();
  static KabupatenCall kabupatenCall = KabupatenCall();
  static KecamatanCall kecamatanCall = KecamatanCall();
}

class ProvinsiCall {
  Future<ApiCallResponse> call() async {
    final baseUrl = WilayahIdGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Provinsi',
      apiUrl: '${baseUrl}/provinces.json',
      callType: ApiCallType.GET,
      headers: {},
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List<String>? provinsiCode(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].code''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? provinsiName(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].name''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class KabupatenCall {
  Future<ApiCallResponse> call({
    String? code = '',
  }) async {
    final baseUrl = WilayahIdGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Kabupaten',
      apiUrl: '${baseUrl}/regencies/${code}.json',
      callType: ApiCallType.GET,
      headers: {},
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List<String>? kabupatenCode(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].code''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? kabupatenName(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].name''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class KecamatanCall {
  Future<ApiCallResponse> call({
    String? regencyCode = '',
  }) async {
    final baseUrl = WilayahIdGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Kecamatan',
      apiUrl: '${baseUrl}/districts/${regencyCode}.json',
      callType: ApiCallType.GET,
      headers: {},
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List<String>? kecamatanCode(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].code''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? kecamatanName(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].name''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

/// End Wilayah Id Group Code

/// Start Klinikku Api Group Code

class KlinikkuApiGroup {
  static String getBaseUrl() => 'https://n8n-ezaj8apw.runner.web.id/webhook';
  static Map<String, String> headers = {};
  static GenerateOneTimePasswordCall generateOneTimePasswordCall =
      GenerateOneTimePasswordCall();
  static WhatsappOtpRequestRegisterCall whatsappOtpRequestRegisterCall =
      WhatsappOtpRequestRegisterCall();
  static WhatsappOtpVerifCall whatsappOtpVerifCall = WhatsappOtpVerifCall();
}

class GenerateOneTimePasswordCall {
  Future<ApiCallResponse> call() async {
    final baseUrl = KlinikkuApiGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'GenerateOneTimePassword',
      apiUrl: '${baseUrl}/generate-one-time-password',
      callType: ApiCallType.GET,
      headers: {},
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? password(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.password''',
      ));
}

class WhatsappOtpRequestRegisterCall {
  Future<ApiCallResponse> call({
    String? whatsappNumber = '',
  }) async {
    final baseUrl = KlinikkuApiGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "whatsapp_number": "${escapeStringForJson(whatsappNumber)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Whatsapp Otp Request Register',
      apiUrl: '${baseUrl}/otp-regis-admin',
      callType: ApiCallType.POST,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? status(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.status''',
      ));
  String? massage(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
  bool? candSendOtp(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.can_send_otp''',
      ));
  int? waitMinutes(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.wait_minutes''',
      ));
}

class WhatsappOtpVerifCall {
  Future<ApiCallResponse> call({
    String? whatsappNumber = '',
    String? adminUuid = '',
    String? otpCode = '',
  }) async {
    final baseUrl = KlinikkuApiGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "whatsapp_number": "${escapeStringForJson(whatsappNumber)}",
  "user_uuid": "${escapeStringForJson(adminUuid)}",
  "otp_code": "${escapeStringForJson(otpCode)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Whatsapp Otp Verif',
      apiUrl: '${baseUrl}/otp-verify',
      callType: ApiCallType.POST,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? status(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.status''',
      ));
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
}

/// End Klinikku Api Group Code

/// Start Supabase Edge Function Group Code

class SupabaseEdgeFunctionGroup {
  static String getBaseUrl() =>
      'https://iduwexmscxaoulkwzwrg.supabase.co/functions/v1';
  static Map<String, String> headers = {};
  static RotateAdminAuthPasswordCall rotateAdminAuthPasswordCall =
      RotateAdminAuthPasswordCall();
  static NotifyStatusDokterCall notifyStatusDokterCall =
      NotifyStatusDokterCall();
}

class RotateAdminAuthPasswordCall {
  Future<ApiCallResponse> call({
    int? whatsappNumber,
    String? emailType = 'admin',
  }) async {
    final baseUrl = SupabaseEdgeFunctionGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "phoneNumber": ${whatsappNumber},
  "emailType": "${escapeStringForJson(emailType)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'RotateAdminAuthPassword',
      apiUrl: '${baseUrl}/rotate-auth-password',
      callType: ApiCallType.POST,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? success(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.success''',
      ));
  String? password(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.password''',
      ));
  dynamic error(dynamic response) => getJsonField(
        response,
        r'''$.error''',
      );
}

class NotifyStatusDokterCall {
  Future<ApiCallResponse> call({
    int? dokterId,
    String? statusLama = '',
    String? statusBaru = '',
    String? anonKey,
  }) async {
    anonKey ??= FFDevEnvironmentValues().anonKey;
    final baseUrl = SupabaseEdgeFunctionGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "dokterid": ${dokterId},
  "status_lama": "${escapeStringForJson(statusLama)}",
  "status_baru": "${escapeStringForJson(statusBaru)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'notifyStatusDokter',
      apiUrl: '${baseUrl}/status_dokter_notification',
      callType: ApiCallType.POST,
      headers: {
        'apikey': '${anonKey}',
        'Authorization': 'Bearer ${anonKey}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
}

/// End Supabase Edge Function Group Code

/// Start Supabase RPC API Group Code

class SupabaseRPCAPIGroup {
  static String getBaseUrl() =>
      'https://iduwexmscxaoulkwzwrg.supabase.co/rest/v1/rpc';
  static Map<String, String> headers = {};
  static GenerateNomorAntrianCall generateNomorAntrianCall =
      GenerateNomorAntrianCall();
}

class GenerateNomorAntrianCall {
  Future<ApiCallResponse> call({
    int? idAntrian,
    int? idDokter,
    int? idSesi,
    String? tanggalBerobat = '',
    String? anonKey,
    String? metodeBayar = '',
    String? antrianStatus = '',
  }) async {
    anonKey ??= FFDevEnvironmentValues().anonKey;
    final baseUrl = SupabaseRPCAPIGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "p_id_antrian": ${idAntrian},
  "p_id_dokter": ${idDokter},
  "p_id_sesi": ${idSesi},
  "p_metode_bayar": "${escapeStringForJson(metodeBayar)}",
  "p_tanggal_berobat": "${escapeStringForJson(tanggalBerobat)}",
  "p_antrian_status": "${escapeStringForJson(antrianStatus)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'GenerateNomorAntrian',
      apiUrl: '${baseUrl}/generate_nomor_antrian',
      callType: ApiCallType.POST,
      headers: {
        'apikey': '${anonKey}',
        'Authorization': 'Bearer ${anonKey}',
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

/// End Supabase RPC API Group Code

class ApiPagingParams {
  int nextPageNumber = 0;
  int numItems = 0;
  dynamic lastResponse;

  ApiPagingParams({
    required this.nextPageNumber,
    required this.numItems,
    required this.lastResponse,
  });

  @override
  String toString() =>
      'PagingParams(nextPageNumber: $nextPageNumber, numItems: $numItems, lastResponse: $lastResponse,)';
}

String _toEncodable(dynamic item) {
  return item;
}

String _serializeList(List? list) {
  list ??= <String>[];
  try {
    return json.encode(list, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("List serialization failed. Returning empty list.");
    }
    return '[]';
  }
}

String _serializeJson(dynamic jsonVar, [bool isList = false]) {
  jsonVar ??= (isList ? [] : {});
  try {
    return json.encode(jsonVar, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("Json serialization failed. Returning empty json.");
    }
    return isList ? '[]' : '{}';
  }
}

String? escapeStringForJson(String? input) {
  if (input == null) {
    return null;
  }
  return input
      .replaceAll('\\', '\\\\')
      .replaceAll('"', '\\"')
      .replaceAll('\n', '\\n')
      .replaceAll('\t', '\\t');
}
