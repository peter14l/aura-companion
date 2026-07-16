import 'package:dio/dio.dart';
import '../models/house_status.dart';
import '../models/aura_event.dart';
import '../models/device_action.dart';

class AuraApiClient {
  final Dio _dio;
  String _baseUrl;

  AuraApiClient({required this._baseUrl})
      : _dio = Dio(BaseOptions(
          connectTimeout: const Duration(seconds: 3),
          receiveTimeout: const Duration(seconds: 3),
          sendTimeout: const Duration(seconds: 3),
        ));

  String get baseUrl => _baseUrl;

  set baseUrl(String value) {
    _baseUrl = value;
    _dio.options.baseUrl = value;
  }

  Future<HouseStatus> getStatus() async {
    try {
      final response = await _dio.get('$_baseUrl/status');
      return HouseStatus.fromJson(response.data as Map<String, dynamic>);
    } on DioException {
      return HouseStatus.offline();
    } catch (_) {
      return HouseStatus.offline();
    }
  }

  Future<List<AuraEvent>> getEvents({DateTime? since}) async {
    try {
      final queryParameters = <String, dynamic>{};
      if (since != null) {
        queryParameters['since'] = since.toIso8601String();
      }
      final response = await _dio.get(
        '$_baseUrl/events',
        queryParameters: queryParameters,
      );
      final data = response.data as List;
      return data
          .map((e) => AuraEvent.fromJson(e as Map<String, dynamic>))
          .toList();
    } on DioException {
      return [];
    } catch (_) {
      return [];
    }
  }

  Future<DeviceStates?> sendCommand(DeviceAction action) async {
    try {
      final response = await _dio.post(
        '$_baseUrl/command',
        data: {'action': action.apiKey},
      );
      if (response.statusCode == 200) {
        return DeviceStates.fromJson(
            response.data as Map<String, dynamic>);
      }
      return null;
    } on DioException {
      return null;
    } catch (_) {
      return null;
    }
  }

  Future<bool> ping() async {
    try {
      final response = await _dio.get('$_baseUrl/ping');
      if (response.statusCode == 200) {
        final data = response.data as Map<String, dynamic>;
        return data['ok'] as bool? ?? false;
      }
      return false;
    } on DioException {
      return false;
    } catch (_) {
      return false;
    }
  }
}
