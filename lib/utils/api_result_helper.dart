import 'package:nfl_library_app/types/api/api_result.dart';
import 'package:nfl_library_app/utils/validation_error_helper.dart';

/// ApiResult 操作用のヘルパー
/// 概要:
///   - Controller で Repository の戻り値を扱うための共通処理
class ApiResultHelper {
  /// ApiResult から成功時のデータを取り出す。エラー時は例外を投げる
  static T unwrap<T>(ApiResult<T> result) {
    return switch (result) {
      ApiSuccess(:final data) => data,
      ApiError(:final message) => throw Exception(message),
      ApiValidationError(:final message, :final errors) => throw Exception(
          errors.isEmpty
              ? message
              : ValidationErrorHelper.errorsToString(errors),
        ),
    };
  }

  /// 例外から画面表示用のメッセージを取り出す（"Exception: " の接頭辞を除く）
  static String errorMessage(Object error) {
    return error.toString().replaceFirst('Exception: ', '');
  }
}
