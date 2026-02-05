/// API Error model for handling errors
class ApiError {
  final String message;
  final int? code;
  final String? details;
  final Map<String, dynamic>? data;

  ApiError({
    required this.message,
    this.code,
    this.details,
    this.data,
  });

  factory ApiError.fromException(dynamic exception) {
    if (exception is ApiError) {
      return exception;
    }
    return ApiError(
      message: exception.toString(),
    );
  }

  factory ApiError.fromJson(Map<String, dynamic> json) {
    return ApiError(
      message: json['message'] ?? json['error'] ?? 'Bir hata oluştu',
      code: json['code'] ?? json['status_code'],
      details: json['details'],
      data: json['data'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'message': message,
      'code': code,
      'details': details,
      'data': data,
    };
  }

  bool get isNetworkError =>
      message.contains('network') ||
      message.contains('connection') ||
      message.contains('internet');

  bool get isServerError => code != null && code! >= 500;

  bool get isClientError => code != null && code! >= 400 && code! < 500;

  @override
  String toString() => message;
}
