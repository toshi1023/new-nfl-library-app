import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nfl_library_app/providers/pages/roster_detail/roster_detail_state.dart';
import 'package:nfl_library_app/types/domain/roster_player_detail.dart';

/// ロスター詳細画面の状態を管理するNotifier
/// API呼び出し・データ整形は RosterDetailScreenController が担当し、ここでは State の更新のみを行う
class RosterDetailNotifier extends Notifier<RosterDetailState> {
  RosterDetailNotifier(this.rosterId);

  /// 表示対象のロスターID
  final int rosterId;

  @override
  RosterDetailState build() => const RosterDetailStateInitial();

  /// 詳細データ取得完了時の State をセット
  void setLoaded(RosterPlayerDetail detail) {
    state = RosterDetailStateLoaded(detail: detail);
  }

  /// エラー状態をセット
  void setError(String message) {
    state = RosterDetailStateError(message: message);
  }
}

/// ロスター詳細画面のProvider（画面離脱時に破棄）
/// 在籍履歴から別シーズンの詳細を重ねて開けるよう、ロスターIDごとに State を分ける
final rosterDetailProvider = NotifierProvider.autoDispose
    .family<RosterDetailNotifier, RosterDetailState, int>(
  RosterDetailNotifier.new,
);
