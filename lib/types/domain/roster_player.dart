/// ロスター選手のドメインモデル
/// APIレスポンスから変換された、Screen表示用の型
class RosterPlayer {
  /// 選手ID（players.id）
  final int id;

  /// ロスターID（rosters.id）。詳細取得に使う
  final int rosterId;
  final String firstName;
  final String lastName;
  final int age;
  final String? imageUrl;
  final int? number;
  final int? rating;
  final String positionName;

  const RosterPlayer({
    required this.id,
    required this.rosterId,
    required this.firstName,
    required this.lastName,
    required this.age,
    this.imageUrl,
    this.number,
    this.rating,
    required this.positionName,
  });
}
