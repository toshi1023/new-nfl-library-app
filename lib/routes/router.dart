import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';
import 'package:nfl_library_app/consts/route_constants.dart';
import 'package:nfl_library_app/screens/pages/home_screen.dart';
import 'package:nfl_library_app/screens/pages/roster_detail_screen.dart';
import 'package:nfl_library_app/screens/pages/menu_screen.dart';

final goRouter = GoRouter(
  // アプリが起動した時
  initialLocation: '/',
  // ルートと画面の紐付けを定義
  routes: _defineRoutes(),
  // 遷移ページがないなどのエラーが発生した時に、遷移するページを定義
  errorPageBuilder: (context, state) => MaterialPage(
    key: state.pageKey,
    child: Scaffold(
      body: Center(
        child: Text(state.error.toString()),
      ),
    ),
  ),
);

/// ルーティングの定義
List<GoRoute> _defineRoutes() {
  return [
    GoRoute(
      path: '/',
      name: RouteConstants.home,
      pageBuilder: (context, state) {
        return MaterialPage(
          key: state.pageKey,
          child: const HomeScreen(),
        );
      },
      // ホーム画面の上に重ねて表示する（戻った時に検索条件・一覧を維持する）
      routes: [
        GoRoute(
          path: 'rosters/:id',
          name: RouteConstants.rosterDetail,
          pageBuilder: (context, state) {
            // 数値でない場合は 0 を渡し、API のバリデーションエラーとして画面に表示する
            final rosterId = int.tryParse(state.pathParameters['id'] ?? '') ?? 0;
            return MaterialPage(
              key: state.pageKey,
              child: RosterDetailScreen(rosterId: rosterId),
            );
          },
        ),
      ],
    ),
  ];
}