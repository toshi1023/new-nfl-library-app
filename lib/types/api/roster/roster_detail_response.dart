import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:nfl_library_app/types/api/roster/roster_response.dart';
import 'package:nfl_library_app/types/api/search/team_response.dart';

part 'roster_detail_response.freezed.dart';
part 'roster_detail_response.g.dart';

/// ロスター詳細のAPIレスポンス型（GET /api/v1/rosters/{id}）
/// 一覧の RosterResponse に所属チーム・スターター情報・在籍履歴を加えたもの
@freezed
abstract class RosterDetailResponse with _$RosterDetailResponse {
  const factory RosterDetailResponse({
    required int id,
    required int season,
    @JsonKey(name: 'team_id') required int teamId,
    @JsonKey(name: 'player_id') required int playerId,
    @JsonKey(name: 'position_id') required int positionId,
    int? number,
    int? rating,
    int? experience,
    required RosterPlayerResponse player,
    required RosterPositionResponse position,
    required TeamResponse team,

    /// スターターでなければ null
    RosterStarterResponse? starter,
    @JsonKey(name: 'madden_attributes')
    required List<MaddenAttributeResponse> maddenAttributes,

    /// 同じ選手の全シーズンのロスター（season の降順。自身も含む）
    required List<RosterCareerResponse> career,
  }) = _RosterDetailResponse;

  factory RosterDetailResponse.fromJson(Map<String, dynamic> json) =>
      _$RosterDetailResponseFromJson(json);
}

/// スターター情報
@freezed
abstract class RosterStarterResponse with _$RosterStarterResponse {
  const factory RosterStarterResponse({
    /// 攻守フラグ（1: Offence, 0: Defence）
    required int odflg,
  }) = _RosterStarterResponse;

  factory RosterStarterResponse.fromJson(Map<String, dynamic> json) =>
      _$RosterStarterResponseFromJson(json);
}

/// 在籍履歴（1シーズン分のロスター）
@freezed
abstract class RosterCareerResponse with _$RosterCareerResponse {
  const factory RosterCareerResponse({
    @JsonKey(name: 'roster_id') required int rosterId,
    required int season,
    required TeamResponse team,
    @JsonKey(name: 'position_name') required String positionName,
    int? number,
    int? rating,
    int? experience,
    @JsonKey(name: 'is_starter') required bool isStarter,
  }) = _RosterCareerResponse;

  factory RosterCareerResponse.fromJson(Map<String, dynamic> json) =>
      _$RosterCareerResponseFromJson(json);
}
