/// ロスター選手詳細のドメインモデル
/// APIレスポンスから変換された、詳細画面表示用の型
class RosterPlayerDetail {
  final int rosterId;
  final int season;
  final String firstName;
  final String lastName;
  final int age;
  final String? imageUrl;
  final int? number;
  final int? rating;
  final int? experience;
  final String positionName;

  /// スターターかどうか
  final bool isStarter;

  /// 生年月日（例: "1996年05月21日"）
  final String? birthdayDate;

  /// 身長（cm）
  final double? height;

  /// 体重（kg）
  final double? weight;
  final String? college;

  /// ドラフト情報（例: "2018年 1st 7th pick（Buffalo Bills）"）
  final String? draft;

  /// チーム名（例: "Buffalo Bills"）
  final String teamName;

  /// チームロゴ画像のアセットパス
  final String? teamLogoImage;

  /// チームのカバー画像のアセットパス
  final String? teamBackImage;
  final List<RosterMaddenAttribute> maddenAttributes;

  /// 在籍履歴（season の降順。自身も含む）
  final List<RosterCareer> careers;

  const RosterPlayerDetail({
    required this.rosterId,
    required this.season,
    required this.firstName,
    required this.lastName,
    required this.age,
    this.imageUrl,
    this.number,
    this.rating,
    this.experience,
    required this.positionName,
    required this.isStarter,
    this.birthdayDate,
    this.height,
    this.weight,
    this.college,
    this.draft,
    required this.teamName,
    this.teamLogoImage,
    this.teamBackImage,
    required this.maddenAttributes,
    required this.careers,
  });
}

/// Madden NFL の評価値
class RosterMaddenAttribute {
  /// 日本語名
  final String label;
  final String value;

  const RosterMaddenAttribute({
    required this.label,
    required this.value,
  });
}

/// 在籍履歴（1シーズン分）
class RosterCareer {
  final int rosterId;
  final int season;
  final String teamName;

  /// チームロゴ画像のアセットパス
  final String? teamLogoImage;
  final String positionName;
  final int? number;
  final int? rating;
  final bool isStarter;

  const RosterCareer({
    required this.rosterId,
    required this.season,
    required this.teamName,
    this.teamLogoImage,
    required this.positionName,
    this.number,
    this.rating,
    required this.isStarter,
  });
}
