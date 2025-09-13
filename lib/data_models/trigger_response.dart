import 'dart:convert';

class TriggerResponse {
  final bool success;
  final String functionName;
  final int? statusCode;
  final String? message;
  final String? error;
  final String? timestamp;

  TriggerResponse({
    required this.success,
    required this.functionName,
    this.statusCode,
    this.message,
    this.error,
    this.timestamp,
  });

  factory TriggerResponse.fromJson(Map<String, dynamic> json) {
    final result = json['result'] ?? {};
    final bodyStr = result['body'];
    Map<String, dynamic> bodyJson = {};
    if (bodyStr != null && bodyStr is String) {
      bodyJson = jsonDecode(bodyStr);
    }
    return TriggerResponse(
      success: json['success'],
      functionName: json['functionName'],
      statusCode: result['statusCode'],
      message: bodyJson['message'],
      error: json['error'],
      timestamp: json['timestamp'],
    );
  }
}
