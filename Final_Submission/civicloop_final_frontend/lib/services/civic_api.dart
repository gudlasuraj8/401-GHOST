import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;

class CivicApiException implements Exception {
  const CivicApiException(this.message, {this.status});

  final String message;
  final int? status;

  @override
  String toString() => message;
}

class CivicApi {
  CivicApi._();

  static final CivicApi instance = CivicApi._();

  static const String baseUrl = String.fromEnvironment(
    'CIVICLOOP_API_URL',
    defaultValue: 'http://192.168.1.105:8080',
  );

  String? _token;

  String? get token => _token;

  bool get isAuthenticated =>
      _token != null && _token!.isNotEmpty;

  void setToken(String token) {
    _token = token;
  }

  void clearToken() {
    _token = null;
  }

  Future<dynamic> request(
    String action, {
    Map<String, dynamic> payload = const {},
    bool authenticated = true,
  }) async {
    if (authenticated && !isAuthenticated) {
      throw const CivicApiException(
        'Please sign in first.',
        status: 401,
      );
    }

    try {
      final response = await http.post(
        Uri.parse(
          '${baseUrl.replaceFirst(RegExp(r"/+$"), "")}/civic/request',
        ),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode({
          'action': action,
          'payload': jsonEncode(payload),
          'token': authenticated ? _token : null,
        }),
      ).timeout(const Duration(seconds: 60));

      if (response.statusCode != 200) {
        throw CivicApiException(
          'Server returned HTTP ${response.statusCode}.',
          status: response.statusCode,
        );
      }

      dynamic result = jsonDecode(response.body);

      // Serverpod may return the JSON response as a string.
      if (result is String) {
        result = jsonDecode(result);
      }

      if (result is! Map) {
        throw const CivicApiException(
          'Invalid response from CivicLoop server.',
        );
      }

      if (result['ok'] != true) {
        final status = result['status'];

        throw CivicApiException(
          result['error']?.toString() ??
              'Request failed.',
          status: status is int
              ? status
              : int.tryParse(status.toString()),
        );
      }

      return result['data'];
    } on CivicApiException {
      rethrow;
    } on TimeoutException {
      throw const CivicApiException(
        'Server request timed out. Please try again.',
      );
    } on FormatException {
      throw const CivicApiException(
        'Invalid server response.',
      );
    } on http.ClientException {
      throw const CivicApiException(
        'Unable to connect to CivicLoop server. '
        'Check your network connection.',
      );
    } catch (_) {
      throw const CivicApiException(
        'Unable to complete the server request.',
      );
    }
  }

  Future<bool> health() async {
    final result = await request(
      'health',
      authenticated: false,
    );

    return result is Map && result['status'] == 'ok';
  }
}