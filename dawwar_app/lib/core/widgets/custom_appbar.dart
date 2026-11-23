import 'package:dawwar_app/core/l10n/localizations_extension.dart';
import 'package:dawwar_app/core/theme/sizes/spacing.dart';
import 'package:dawwar_app/core/utils/app_icons.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class CustomAppbar extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final PreferredSizeWidget? bottom;

  const CustomAppbar({super.key, this.title, this.bottom});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      leadingWidth: 100,
      leading: const _AppBackButton(),
    );
  }

  @override
  Size get preferredSize =>
      Size.fromHeight(kToolbarHeight + (bottom?.preferredSize.height ?? 0));
}

class _AppBackButton extends StatelessWidget {
  const _AppBackButton();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: context.pop,
      child:  Padding(
        padding: const .symmetric(horizontal: AppSpacing.s22),
        child: Card(
          elevation: 2,
          child: Transform.flip(
            flipX: context.l10n.localeName=="en",
            child: const Icon(AppIcons.back),
          ),
        ),
      ),
    );
  }
}