import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;

class ApiService {
  static const String _baseUrl =
      'https://barberiatecno.app.n8n.cloud/webhook';

  static const Duration _timeout = Duration(seconds: 15);

  // ── Headers comunes ──────────────────────────────────────────────────────
  static const Map<String, String> _jsonHeaders = {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };

  // ── Obtener servicios ────────────────────────────────────────────────────
  Future<List<dynamic>> fetchServices() async {
    try {
      final response = await http
          .get(
            Uri.parse('$_baseUrl/barber-services'),
            headers: _jsonHeaders,
          )
          .timeout(_timeout);

      _checkStatus(response, 'Error al cargar servicios');

      final data = json.decode(response.body);

      if (data['services'] == null) {
        throw ApiException('La respuesta no contiene servicios');
      }

      return data['services'] as List<dynamic>;
    } on ApiException {
      rethrow;
    } on SocketException {
      throw ApiException('Sin conexión a internet');
    } on FormatException {
      throw ApiException('Respuesta inesperada del servidor');
    } catch (e) {
      throw ApiException('Error inesperado: $e');
    }
  }

  // ── Registrar usuario ────────────────────────────────────────────────────
  Future<void> registerUser(
    String name,
    String email,
    String password,
  ) async {
    _validateRegisterFields(name, email, password);

    try {
      final response = await http
          .post(
            Uri.parse('$_baseUrl/registro-usuario'),
            headers: _jsonHeaders,
            body: json.encode({
              'nombre': name.trim(),
              'email': email.trim().toLowerCase(),
              'password': password,
            }),
          )
          .timeout(_timeout);

      _checkStatus(response, 'Error al registrar usuario');
    } on ApiException {
      rethrow;
    } on SocketException {
      throw ApiException('Sin conexión a internet');
    } on FormatException {
      throw ApiException('Respuesta inesperada del servidor');
    } catch (e) {
      throw ApiException('Error inesperado: $e');
    }
  }

  // ── Helpers privados ─────────────────────────────────────────────────────

  void _checkStatus(http.Response response, String errorMessage) {
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw ApiException(
        '$errorMessage (código ${response.statusCode})',
        statusCode: response.statusCode,
      );
    }
  }

  void _validateRegisterFields(String name, String email, String password) {
    if (name.trim().isEmpty) {
      throw ApiException('El nombre no puede estar vacío');
    }
    if (!RegExp(r'^[\w\.\-]+@[\w\-]+\.\w+$').hasMatch(email.trim())) {
      throw ApiException('El correo electrónico no es válido');
    }
    if (password.length < 6) {
      throw ApiException('La contraseña debe tener al menos 6 caracteres');
    }
  }
}

// ── Excepción personalizada ──────────────────────────────────────────────────
class ApiException implements Exception {
  final String message;
  final int? statusCode;

  const ApiException(this.message, {this.statusCode});

  @override
  String toString() => statusCode != null
      ? 'ApiException[$statusCode]: $message'
      : 'ApiException: $message';
}