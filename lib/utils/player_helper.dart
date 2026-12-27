import 'package:nfl_library_app/consts/common_constants.dart';

/// 選手・チーム情報の表示用ヘルパー
/// 概要:
///   - APIレスポンスをドメインモデルに変換する際の共通処理
class PlayerHelper {
  /// 選択シーズン時点の年齢を計算
  /// birthday_year を優先し、無ければ誕生日文字列（"YYYYMMDD"）の先頭4桁を使う
  static int calculateAge({
    required int? birthdayYear,
    required String birthday,
    required int season,
  }) {
    final birthYear = birthdayYear ?? int.parse(birthday.substring(0, 4));
    return season - birthYear;
  }

  /// チームロゴ画像のアセットパス（画像ファイル名が無ければ null）
  static String? teamLogoImagePath(String? imageFile) {
    return imageFile != null ? '${CommonConstants.teamLogoImageDir}$imageFile' : null;
  }

  /// チームのカバー画像のアセットパス（画像ファイル名が無ければ null）
  static String? teamBackImagePath(String? backImageFile) {
    return backImageFile != null
        ? '${CommonConstants.teamBackImageDir}$backImageFile'
        : null;
  }

  /// ドラフト情報を1つの表示用文字列にまとめる（例: "2018年 1st 7th pick（Buffalo Bills）"）
  /// 年・ラウンド・指名順のいずれも無ければ null
  static String? draftText({
    int? year,
    String? round,
    String? rank,
    String? team,
  }) {
    final parts = [
      if (year != null) '$year年',
      if (round != null && round.isNotEmpty) round,
      if (rank != null && rank.isNotEmpty) rank,
    ];
    if (parts.isEmpty) return null;

    final text = parts.join(' ');
    return team != null && team.isNotEmpty ? '$text（$team）' : text;
  }
}
