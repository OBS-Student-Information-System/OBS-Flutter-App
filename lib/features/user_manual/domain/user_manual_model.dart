import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_manual_model.freezed.dart';
part 'user_manual_model.g.dart';

@freezed
class UserManual with _$UserManual {
  const factory UserManual({
    @JsonKey(name: 'pdf_base64') required String pdfBase64,
    @JsonKey(name: 'size_bytes') required int sizeBytes,
    @JsonKey(name: 'fetched_at') required String fetchedAt,
  }) = _UserManual;

  factory UserManual.fromJson(Map<String, dynamic> json) =>
      _$UserManualFromJson(json);
}
