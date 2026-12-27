/// アプリ共通の定数を定義するクラス
class CommonConstants {
  /// アプリ名
  static const String appName = "NFL Library";

  /********************************************
   * 画像のパス
   ********************************************/
  /// NFLロゴ画像のパス(assets/images/nfl_logo/nfl_logo_resize.jpg)
  static const String nflLogoImage = "assets/images/nfl_logo/nfl_logo_resize.png";

  /// チームロゴ画像のディレクトリ（APIの image_file を連結して使う）
  static const String teamLogoImageDir = "assets/images/logos/";

  /// チームのカバー画像のディレクトリ（APIの back_image_file を連結して使う）
  static const String teamBackImageDir = "assets/images/background_images/";
}