/// AppBarの共通クラス

import 'package:flutter/material.dart';
import 'package:nfl_library_app/screens/components/logos/custom_app_logo.dart';
import 'package:nfl_library_app/consts/style_constants.dart';

class CustomAppMainBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppMainBar({super.key, this.automaticallyImplyLeading = false});

  /// 戻るボタンを表示するか（遷移先の画面では true を指定する）
  final bool automaticallyImplyLeading;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    // 戻るボタンが実際に表示される場合（AppBar と同じ判定）はロゴを表示しない
    final bool showsBackButton = automaticallyImplyLeading &&
        (ModalRoute.of(context)?.impliesAppBarDismissal ?? false);

    return AppBar(
      centerTitle: false,
      automaticallyImplyLeading: automaticallyImplyLeading,
      foregroundColor: StyleConstants.whiteColor,
      title: showsBackButton ? null : const CustomAppLogo(),
      actions: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: IconButton(
            color: StyleConstants.whiteColor,
            icon: const Icon(IconData(0xe498, fontFamily: 'MaterialIcons')),
            onPressed: () {
              // アカウント編集がクリックされた時
              Navigator.of(context).pushNamed("/account_edit");
            },
          )
        ),
      ],
      backgroundColor: StyleConstants.appColor,
    );
  }
}