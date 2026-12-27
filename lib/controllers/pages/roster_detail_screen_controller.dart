import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nfl_library_app/providers/pages/roster_detail/roster_detail_provider.dart';
import 'package:nfl_library_app/repositories/roster/roster_repository.dart';
import 'package:nfl_library_app/repositories/roster/roster_repository_impl.dart';
import 'package:nfl_library_app/types/api/roster/roster_detail_response.dart';
import 'package:nfl_library_app/types/domain/roster_player_detail.dart';
import 'package:nfl_library_app/utils/api_result_helper.dart';
import 'package:nfl_library_app/utils/player_helper.dart';

/// ロスター詳細画面のコントローラー
class RosterDetailScreenController {
  final WidgetRef _ref;
  final RosterRepository _rosterRepository;

  RosterDetailScreenController(
    this._ref, {
    RosterRepository? rosterRepository,
  }) : _rosterRepository = rosterRepository ?? RosterRepositoryImpl();

  /// ロスター詳細を取得し、ドメインモデルに変換して State に反映する
  /// 取得に失敗した場合はエラー状態をセットし、例外を投げる
  Future<RosterPlayerDetail> fetchDetail(int rosterId) async {
    final notifier = _ref.read(rosterDetailProvider(rosterId).notifier);

    try {
      final detail = _toRosterPlayerDetail(
        ApiResultHelper.unwrap(
          await _rosterRepository.getRosterDetail(rosterId),
        ),
      );
      notifier.setLoaded(detail);
      return detail;
    } catch (e) {
      notifier.setError(ApiResultHelper.errorMessage(e));
      rethrow;
    }
  }

  /// ロスター詳細のAPIレスポンスを詳細画面用のドメインモデルに変換
  RosterPlayerDetail _toRosterPlayerDetail(RosterDetailResponse roster) {
    final player = roster.player;
    final team = roster.team;

    return RosterPlayerDetail(
      rosterId: roster.id,
      season: roster.season,
      firstName: player.firstname,
      lastName: player.lastname,
      age: PlayerHelper.calculateAge(
        birthdayYear: player.birthdayYear,
        birthday: player.birthday,
        season: roster.season,
      ),
      imageUrl: player.imageFile != null ? player.imageUrl : null,
      number: roster.number,
      rating: roster.rating,
      experience: roster.experience,
      positionName: roster.position.name,
      isStarter: roster.starter != null,
      birthdayDate: player.birthdayDate,
      height: player.height,
      weight: player.weight,
      college: player.college,
      draft: PlayerHelper.draftText(
        year: player.draftedYear,
        round: player.draftedRound,
        rank: player.draftedRank,
        team: player.draftedTeam,
      ),
      teamName: '${team.city} ${team.name}',
      teamLogoImage: PlayerHelper.teamLogoImagePath(team.imageFile),
      teamBackImage: PlayerHelper.teamBackImagePath(team.backImageFile),
      maddenAttributes: roster.maddenAttributes
          .map((a) => RosterMaddenAttribute(label: a.label, value: a.value))
          .toList(),
      careers: roster.career
          .map((c) => RosterCareer(
                rosterId: c.rosterId,
                season: c.season,
                teamName: '${c.team.city} ${c.team.name}',
                teamLogoImage: PlayerHelper.teamLogoImagePath(c.team.imageFile),
                positionName: c.positionName,
                number: c.number,
                rating: c.rating,
                isStarter: c.isStarter,
              ))
          .toList(),
    );
  }
}
