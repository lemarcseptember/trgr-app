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
    return RecentExecution(
      jobName: json['jobName'] ?? 'Unknown Job',
      jobStatus: json['status'] ?? 'Unknown Status',
      jobTimeStamp: json['timestamp'] ?? 'Unknown TimeStamp',
      userFirstName: json['userFirstName'],
      userLastName: json['userLastName'],
      message: json['message'],
    );
  }
}
