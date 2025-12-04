import 'dart:convert';

class RecentExecution {
  String jobName;
  String jobStatus;
  String jobTimeStamp;
  String? userFirstName;
  String? userLastName;
  Map<String, dynamic>? message;

  RecentExecution({
    required this.jobName,
    required this.jobStatus,
    required this.jobTimeStamp,
    this.userFirstName,
    this.userLastName,
    this.message,
  });

  factory RecentExecution.fromJson(Map<String, dynamic> json) {
    // Determine job name from common keys
    final jobName =
        json['jobName'] ??
        json['functionName'] ??
        json['function'] ??
        'Unknown Job';

    // Extract candidate maps
    final Map<String, dynamic> result = (json['result'] is Map)
        ? Map<String, dynamic>.from(json['result'])
        : <String, dynamic>{};

    Map<String, dynamic> messageMap = {};
    if (json['message'] is Map<String, dynamic>) {
      messageMap = Map<String, dynamic>.from(json['message']);
    }

    // If messageMap contains an outer 'body' string, try decode it
    if (messageMap['body'] is String) {
      try {
        final decoded = jsonDecode(messageMap['body']);
        if (decoded is Map<String, dynamic>) {
          messageMap = decoded;
        }
      } catch (_) {}
    }

    // Also if result contains a 'body' string, decode into resultBody
    Map<String, dynamic> resultBody = {};
    if (result['body'] is String) {
      try {
        final decoded = jsonDecode(result['body']);
        if (decoded is Map<String, dynamic>) resultBody = decoded;
      } catch (_) {}
    } else if (result.isNotEmpty) {
      resultBody = result;
    }

    // PRIORITY: explicit failure signals
    final explicitSuccess = json.containsKey('success')
        ? json['success']
        : null;
    if (explicitSuccess is bool && explicitSuccess == false) {
      final jobTimeStamp =
          json['timestamp'] ??
          json['time'] ??
          json['jobTimeStamp'] ??
          'Unknown TimeStamp';
      // Prefer messageMap then resultBody for message
      final message = messageMap.isNotEmpty
          ? messageMap
          : (resultBody.isNotEmpty ? resultBody : null);
      return RecentExecution(
        jobName: jobName,
        jobStatus: 'Failure',
        jobTimeStamp: jobTimeStamp,
        userFirstName: json['userFirstName'],
        userLastName: json['userLastName'],
        message: message != null ? Map<String, dynamic>.from(message) : null,
      );
    }

    // If either messageMap or resultBody contains error indicators, mark Failure
    if ((messageMap['errorMessage'] != null) ||
        (messageMap['errorType'] != null) ||
        (resultBody['errorMessage'] != null) ||
        (resultBody['errorType'] != null)) {
      final jobTimeStamp =
          json['timestamp'] ??
          json['time'] ??
          json['jobTimeStamp'] ??
          'Unknown TimeStamp';
      final message = messageMap.isNotEmpty
          ? messageMap
          : (resultBody.isNotEmpty ? resultBody : null);
      return RecentExecution(
        jobName: jobName,
        jobStatus: 'Failure',
        jobTimeStamp: jobTimeStamp,
        userFirstName: json['userFirstName'],
        userLastName: json['userLastName'],
        message: message != null ? Map<String, dynamic>.from(message) : null,
      );
    }

    // Otherwise infer status from explicit fields
    String jobStatus;
    if (json.containsKey('status') && json['status'] != null) {
      jobStatus = json['status'].toString();
    } else if (resultBody['status'] != null) {
      jobStatus = resultBody['status'].toString();
    } else if (messageMap['status'] != null) {
      jobStatus = messageMap['status'].toString();
    } else if (explicitSuccess is bool) {
      jobStatus = explicitSuccess ? 'Success' : 'Failure';
    } else {
      jobStatus = 'Unknown Status';
    }

    final jobTimeStamp =
        json['timestamp'] ??
        json['time'] ??
        json['jobTimeStamp'] ??
        'Unknown TimeStamp';

    Map<String, dynamic>? message;
    if (messageMap.isNotEmpty) {
      message = Map<String, dynamic>.from(messageMap);
    } else if (resultBody.isNotEmpty) {
      message = Map<String, dynamic>.from(resultBody);
    }

    return RecentExecution(
      jobName: jobName,
      jobStatus: jobStatus,
      jobTimeStamp: jobTimeStamp,
      userFirstName: json['userFirstName'],
      userLastName: json['userLastName'],
      message: message,
    );
  }
}
