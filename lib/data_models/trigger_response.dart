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
    // Normalize common wrapper patterns: outer 'body' string, or nested 'result'
    Map<String, dynamic> norm = Map<String, dynamic>.from(json);

    // If the server wrapped the real payload in a 'body' string, decode it
    if (norm.containsKey('body') && norm['body'] is String) {
      try {
        final decodedBody = jsonDecode(norm['body']);
        if (decodedBody is Map<String, dynamic>) {
          norm = decodedBody;
        }
      } catch (_) {}
    }

    final result = (norm['result'] is Map)
        ? Map<String, dynamic>.from(norm['result'])
        : <String, dynamic>{};

    // Prefer messages from result, then top-level keys
    String? message =
        result['message'] ??
        result['errorMessage'] ??
        norm['message'] ??
        norm['errorMessage'];
    String? error =
        norm['error'] ??
        norm['errorType'] ??
        result['errorType'] ??
        result['error'];

    // statusCode may live under result or top-level
    int? statusCode;
    try {
      final sc = result['statusCode'] ?? norm['statusCode'];
      if (sc != null) statusCode = sc is int ? sc : int.tryParse(sc.toString());
    } catch (_) {}

    return TriggerResponse(
      success: norm['success'] == true,
      functionName: (norm['functionName'] ?? '') as String,
      statusCode: statusCode,
      message: message?.toString(),
      error: error?.toString(),
      timestamp: norm['timestamp']?.toString(),
    );
  }
}
