import 'package:equatable/equatable.dart';

class ApiErrorModel extends Equatable {
  final int? statusCode;
  final String message;
  final Map<String, String>? validationErrors;

  const ApiErrorModel({
    required this.message,
    this.statusCode,
    this.validationErrors,
  });

  factory ApiErrorModel.fromJson(Map<String, dynamic> json, {int? statusCode}) {
    final rawErrors = json['validationErrors'];

    return ApiErrorModel(
      message: (json['message'] as String?) ?? 'Something went wrong',
      statusCode: (json['status'] as int?) ?? statusCode,
      validationErrors: rawErrors is Map
          ? rawErrors.map(
              (key, value) => MapEntry(key.toString(), value.toString()),
            )
          : null,
    );
  }

  bool get hasValidationErrors =>
      validationErrors != null && validationErrors!.isNotEmpty;

  String get validationSummary =>
      validationErrors?.values.join('\n') ?? message;

  String? errorFor(String field) => validationErrors?[field];

  @override
  List<Object?> get props => [message, statusCode, validationErrors];
}