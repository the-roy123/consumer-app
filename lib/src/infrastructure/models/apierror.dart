import 'dart:convert';

class ApiError {
  final String message;
  final int? statuscode;
  final int? errorCode;
  final dynamic stackTrace;
  ApiError({
    required this.message,
    this.statuscode,
    this.errorCode,
    this.stackTrace,
  });

  ApiError copyWith({
    required String message,
    int? statuscode,
    int? errorCode,
    dynamic stackTrace,
  }) {
    return ApiError(
      message: this.message,
      statuscode: statuscode ?? this.statuscode,
      errorCode: errorCode ?? this.errorCode,
      stackTrace: stackTrace ?? this.stackTrace,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'message': message,
      'statuscode': statuscode,
      'errorCode': errorCode,
      'stackTrace': stackTrace,
    };
  }

  factory ApiError.fromMap(Map<String, dynamic> map) {
    return ApiError(
      message: map['message'],
      statuscode: map['statuscode'],
      errorCode: map['errorCode'],
      stackTrace: map['stackTrace'],
    );
  }

  String toJson() => json.encode(toMap());

  factory ApiError.fromJson(String source) =>
      ApiError.fromMap(json.decode(source));

  @override
  String toString() {
    return 'ApiError(message: $message, statuscode: $statuscode, errorCode: $errorCode, stackTrace: $stackTrace)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is ApiError &&
        other.message == message &&
        other.statuscode == statuscode &&
        other.errorCode == errorCode &&
        other.stackTrace == stackTrace;
  }

  @override
  int get hashCode {
    return message.hashCode ^
        statuscode.hashCode ^
        errorCode.hashCode ^
        stackTrace.hashCode;
  }
}
