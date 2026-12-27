import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:nfl_library_app/consts/route_constants.dart';
import 'package:nfl_library_app/consts/style_constants.dart';
import 'package:nfl_library_app/controllers/pages/roster_detail_screen_controller.dart';
import 'package:nfl_library_app/providers/pages/roster_detail/roster_detail_provider.dart';
import 'package:nfl_library_app/providers/pages/roster_detail/roster_detail_state.dart';
import 'package:nfl_library_app/screens/components/bars/custom_app_main_bar.dart';
import 'package:nfl_library_app/types/domain/roster_player_detail.dart';
import 'package:nfl_library_app/utils/common_function.dart';
import 'package:nfl_library_app/utils/loading_helper.dart';

/// ロスター詳細画面
class RosterDetailScreen extends ConsumerStatefulWidget {
  const RosterDetailScreen({super.key, required this.rosterId});

  /// 表示対象のロスターID（rosters.id）
  final int rosterId;

  @override
  ConsumerState<RosterDetailScreen> createState() => _RosterDetailScreenState();
}

class _RosterDetailScreenState extends ConsumerState<RosterDetailScreen> {
  // ヘッダーの高さ
  static const double _headerHeight = 200;
  // 選手画像のサイズ
  static const double _playerImageSize = 80;
  // チームロゴのサイズ
  static const double _teamLogoSize = 30;

  // コントローラー
  late RosterDetailScreenController _controller;
  bool _initialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _controller = RosterDetailScreenController(ref);

    if (!_initialized) {
      _initialized = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _fetchDetail();
      });
    }
  }

  /// 詳細データの取得
  Future<void> _fetchDetail() async {
    try {
      await LoadingHelper.withLoading(ref, () async {
        await _controller.fetchDetail(widget.rosterId);
      }, message: '選手データを取得中...');
    } catch (e) {
      if (mounted) {
        CommonFunctions.showErrorSnackBar(context, e.toString());
      }
    }
  }

  /// 在籍履歴のタップ時に、そのシーズンの詳細画面へ遷移する
  void callbackTapCareer(RosterCareer career) {
    if (career.rosterId == widget.rosterId) return;
    context.pushNamed(
      RouteConstants.rosterDetail,
      pathParameters: {'id': '${career.rosterId}'},
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(rosterDetailProvider(widget.rosterId));

    return Scaffold(
      appBar: const CustomAppMainBar(automaticallyImplyLeading: true),
      body: switch (state) {
        RosterDetailStateInitial() => const Center(child: Text('データを読み込み中...')),
        RosterDetailStateLoading() =>
          const Center(child: CircularProgressIndicator()),
        RosterDetailStateLoaded(:final detail) => _buildDetail(detail),
        RosterDetailStateError(:final message) => _buildErrorView(message),
      },
    );
  }

  /// 詳細の描画
  Widget _buildDetail(RosterPlayerDetail detail) {
    return ListView(
      padding: const EdgeInsets.only(bottom: StyleConstants.xxl),
      children: [
        _buildHeader(detail),
        _buildSection('プロフィール', _buildProfile(detail)),
        _buildSection('Madden 評価値', _buildMaddenAttributes(detail)),
        _buildSection('在籍履歴', _buildCareers(detail)),
      ],
    );
  }

  /// ヘッダー（チームのカバー画像・選手画像・名前・ポジション・チーム）の描画
  Widget _buildHeader(RosterPlayerDetail detail) {
    return SizedBox(
      height: _headerHeight,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // 背景（チームのカバー画像）
          detail.teamBackImage != null
              ? Image.asset(
                  detail.teamBackImage!,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                      Container(color: StyleConstants.appColor),
                )
              : Container(color: StyleConstants.appColor),
          // 文字を読みやすくするための暗いオーバーレイ
          Container(color: Colors.black.withValues(alpha: 0.45)),
          Padding(
            padding: const EdgeInsets.all(StyleConstants.lg),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(StyleConstants.sm),
                  child: detail.imageUrl != null
                      ? Image.network(
                          detail.imageUrl!,
                          width: _playerImageSize,
                          height: _playerImageSize,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) =>
                              _buildEmptyImage(),
                        )
                      : _buildEmptyImage(),
                ),
                const SizedBox(width: StyleConstants.md),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          _buildPositionBadge(detail.positionName),
                          const SizedBox(width: StyleConstants.sm),
                          Text(
                            '#${detail.number ?? '-'}',
                            style: const TextStyle(
                              fontSize: StyleConstants.fontSizeNormal,
                              fontWeight: FontWeight.bold,
                              color: StyleConstants.whiteColor,
                            ),
                          ),
                          if (detail.isStarter) ...[
                            const SizedBox(width: StyleConstants.sm),
                            _buildStarterBadge(),
                          ],
                        ],
                      ),
                      const SizedBox(height: StyleConstants.xs),
                      Text(
                        '${detail.firstName} ${detail.lastName}',
                        style: const TextStyle(
                          fontSize: StyleConstants.fontSizeLg,
                          fontWeight: FontWeight.bold,
                          color: StyleConstants.whiteColor,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: StyleConstants.xs),
                      Row(
                        children: [
                          if (detail.teamLogoImage != null) ...[
                            Image.asset(
                              detail.teamLogoImage!,
                              width: _teamLogoSize,
                              errorBuilder: (context, error, stackTrace) =>
                                  const SizedBox.shrink(),
                            ),
                            const SizedBox(width: StyleConstants.sm),
                          ],
                          Expanded(
                            child: Text(
                              '${detail.season}年 ${detail.teamName}',
                              style: const TextStyle(
                                fontSize: StyleConstants.fontSizeSm,
                                color: StyleConstants.whiteColor,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// セクション（見出し + 内容）の描画
  Widget _buildSection(String title, Widget child) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        StyleConstants.lg,
        StyleConstants.xl,
        StyleConstants.lg,
        0,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: StyleConstants.fontSizeMd,
              fontWeight: FontWeight.bold,
              color: StyleConstants.appColor,
            ),
          ),
          const Divider(),
          child,
        ],
      ),
    );
  }

  /// プロフィールの描画
  Widget _buildProfile(RosterPlayerDetail detail) {
    return Column(
      children: [
        _buildInfoRow('年齢', '${detail.age}歳'),
        _buildInfoRow('生年月日', detail.birthdayDate),
        _buildInfoRow(
          '身長',
          detail.height != null ? '${detail.height}cm' : null,
        ),
        _buildInfoRow(
          '体重',
          detail.weight != null ? '${detail.weight}kg' : null,
        ),
        _buildInfoRow('出身大学', detail.college),
        _buildInfoRow('ドラフト', detail.draft),
        _buildInfoRow(
          'NFL経験年数',
          detail.experience != null ? '${detail.experience}年' : null,
        ),
      ],
    );
  }

  /// Madden 評価値の描画（総合評価 + 全項目の一覧）
  Widget _buildMaddenAttributes(RosterPlayerDetail detail) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            const Text(
              '総合評価',
              style: TextStyle(
                fontSize: StyleConstants.fontSizeSm,
                color: StyleConstants.darkGray,
              ),
            ),
            const SizedBox(width: StyleConstants.sm),
            Text(
              '${detail.rating ?? '-'}',
              style: const TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: StyleConstants.deepBlue,
              ),
            ),
          ],
        ),
        const SizedBox(height: StyleConstants.sm),
        if (detail.maddenAttributes.isEmpty)
          const Text(
            '評価値データがありません',
            style: TextStyle(color: StyleConstants.gray),
          )
        else
          ...detail.maddenAttributes.map(
            (attribute) => _buildInfoRow(attribute.label, attribute.value),
          ),
      ],
    );
  }

  /// 在籍履歴の描画（表示中のシーズンは強調し、それ以外はタップで遷移）
  Widget _buildCareers(RosterPlayerDetail detail) {
    return Column(
      children: detail.careers.map((career) {
        final isCurrent = career.rosterId == detail.rosterId;
        return InkWell(
          onTap: isCurrent ? null : () => callbackTapCareer(career),
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: StyleConstants.sm,
              vertical: StyleConstants.sm,
            ),
            decoration: BoxDecoration(
              color: isCurrent ? StyleConstants.lightGray : null,
              borderRadius: BorderRadius.circular(StyleConstants.xs),
            ),
            child: Row(
              children: [
                SizedBox(
                  width: 56,
                  child: Text(
                    '${career.season}年',
                    style: const TextStyle(
                      fontSize: StyleConstants.fontSizeSm,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                if (career.teamLogoImage != null) ...[
                  Image.asset(
                    career.teamLogoImage!,
                    width: _teamLogoSize,
                    errorBuilder: (context, error, stackTrace) =>
                        const SizedBox(width: _teamLogoSize),
                  ),
                  const SizedBox(width: StyleConstants.sm),
                ],
                Expanded(
                  child: Text(
                    career.teamName,
                    style: const TextStyle(fontSize: StyleConstants.fontSizeSm),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                _buildPositionBadge(career.positionName),
                const SizedBox(width: StyleConstants.sm),
                SizedBox(
                  width: 36,
                  child: Text(
                    '#${career.number ?? '-'}',
                    style: const TextStyle(
                      fontSize: StyleConstants.fontSizeXs,
                      color: StyleConstants.gray,
                    ),
                  ),
                ),
                SizedBox(
                  width: 28,
                  child: Text(
                    '${career.rating ?? '-'}',
                    textAlign: TextAlign.end,
                    style: const TextStyle(
                      fontSize: StyleConstants.fontSizeSm,
                      fontWeight: FontWeight.bold,
                      color: StyleConstants.darkGray,
                    ),
                  ),
                ),
                SizedBox(
                  width: 24,
                  child: career.isStarter
                      ? const Icon(
                          Icons.star,
                          size: StyleConstants.lg,
                          color: Colors.amber,
                        )
                      : null,
                ),
                Icon(
                  Icons.chevron_right,
                  color: isCurrent ? Colors.transparent : StyleConstants.gray,
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  /// ラベルと値の1行を描画（値が無い場合は "-" を表示）
  Widget _buildInfoRow(String label, String? value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: StyleConstants.xs),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Text(
              label,
              style: const TextStyle(
                fontSize: StyleConstants.fontSizeSm,
                color: StyleConstants.darkGray,
              ),
            ),
          ),
          const SizedBox(width: StyleConstants.sm),
          Flexible(
            child: Text(
              value == null || value.isEmpty ? '-' : value,
              textAlign: TextAlign.start,
              style: const TextStyle(
                fontSize: StyleConstants.fontSizeSm,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// ポジションのバッジを描画
  Widget _buildPositionBadge(String positionName) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: StyleConstants.sm,
        vertical: 2,
      ),
      decoration: BoxDecoration(
        color: StyleConstants.appColor,
        borderRadius: BorderRadius.circular(StyleConstants.xs),
      ),
      child: Text(
        positionName,
        style: const TextStyle(
          fontSize: StyleConstants.fontSizeXs,
          color: StyleConstants.whiteColor,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  /// スターターのバッジを描画
  Widget _buildStarterBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: StyleConstants.sm,
        vertical: 2,
      ),
      decoration: BoxDecoration(
        color: Colors.amber,
        borderRadius: BorderRadius.circular(StyleConstants.xs),
      ),
      child: const Text(
        'STARTER',
        style: TextStyle(
          fontSize: StyleConstants.fontSizeXs,
          color: Colors.black87,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  /// 空画像の描画
  Widget _buildEmptyImage() {
    return Container(
      width: _playerImageSize,
      height: _playerImageSize,
      color: StyleConstants.lightGray,
      child: const Icon(
        Icons.person,
        color: StyleConstants.gray,
        size: 48,
      ),
    );
  }

  /// エラー表示
  Widget _buildErrorView(String message) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(message),
          const SizedBox(height: StyleConstants.lg),
          ElevatedButton(
            onPressed: _fetchDetail,
            child: const Text('再試行'),
          ),
        ],
      ),
    );
  }
}
