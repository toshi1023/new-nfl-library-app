/// ルート名を定義するクラス
/// GoRouter の name と画面遷移（pushNamed など）で同じ値を使う
class RouteConstants {
  /// ホーム画面
  static const String home = 'initial';

  /// ロスター詳細画面（パスパラメータ: id = ロスターID）
  static const String rosterDetail = 'rosterDetail';
}
