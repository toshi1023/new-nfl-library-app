import 'package:nfl_library_app/types/domain/roster_player_detail.dart';

/// ロスター詳細画面の状態を管理するsealed class
sealed class RosterDetailState {
  const RosterDetailState();
}

/// 初期状態
class RosterDetailStateInitial extends RosterDetailState {
  const RosterDetailStateInitial();
}

/// ローディング中
class RosterDetailStateLoading extends RosterDetailState {
  const RosterDetailStateLoading();
}

/// 正常取得完了
class RosterDetailStateLoaded extends RosterDetailState {
  final RosterPlayerDetail detail;
  const RosterDetailStateLoaded({required this.detail});
}

/// エラー
class RosterDetailStateError extends RosterDetailState {
  final String message;
  const RosterDetailStateError({required this.message});
}
