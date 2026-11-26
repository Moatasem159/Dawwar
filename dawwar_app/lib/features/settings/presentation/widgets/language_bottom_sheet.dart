import 'package:dawwar_app/core/l10n/localizations_extension.dart';
import 'package:dawwar_app/core/theme/sizes/radius.dart';
import 'package:dawwar_app/core/theme/sizes/spacing.dart';
import 'package:dawwar_app/core/theme/themes_extension.dart';
import 'package:dawwar_app/core/utils/app_icons.dart';
import 'package:dawwar_app/core/widgets/custom_bottom_sheet.dart';
import 'package:dawwar_app/features/settings/cubits/settings_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:material_ui/material_ui.dart';

class LanguageButton extends StatelessWidget {
  const LanguageButton({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocSelector<SettingsCubit, SettingsState, Locale>(
      selector: (state) => state.locale,
      builder: (context, state) {
        return GestureDetector(
          onTap: () {
            showModalBottomSheet(
              context: context,
              builder: (context) => LanguageBottomSheet(
                onSelected: (value) =>
                    context.read<SettingsCubit>().setLocale(value),
              ),
            );
          },
          child: Container(
            padding: const .symmetric(
              horizontal: AppSpacing.s8,
              vertical: AppSpacing.s6,
            ),
            decoration: ShapeDecoration(
              color: context.colorScheme.surfaceContainer,
              shape: RoundedSuperellipseBorder(borderRadius: .circular(12)),
            ),
            child: Row(
              spacing: AppSpacing.s8,
              children: [
                Icon(AppIcons.globe, color: context.primary),
                Text(state.nativeName, style: context.s18.medium),
                const Icon(AppIcons.arrowDown, color: Colors.grey, size: 16),
              ],
            ),
          ),
        );
      },
    );
  }
}

class LanguageBottomSheet extends StatelessWidget {
  const LanguageBottomSheet({super.key, this.onSelected});

  final ValueChanged<Locale>? onSelected;

  @override
  Widget build(BuildContext context) {
    return CustomBottomSheet(
      body: RadioGroup<Locale>(
        groupValue: context.currentLocale,
        onChanged: (code) {
          if (code == null) return;
          onSelected?.call(code);
        },
        child: Column(
          spacing: AppSpacing.s16,
          mainAxisSize: .min,
          children: [
            const _LanguageOption(
              value: Locale('ar'),
              title: 'العربية',
              subtitle: 'من اليمين لليسار (RTL)',
              welcome: 'مرحبًا بك في دوّر',
            ),
            const _LanguageOption(
              value: Locale('en'),
              title: 'English',
              subtitle: 'Left-to-right (LTR)',
              welcome: 'Welcome to Dawwar',
            ),
            _InfoNote(text: context.l10n.languageHint),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}

class _LanguageOption extends StatelessWidget {
  const _LanguageOption({
    required this.value,
    required this.title,
    required this.subtitle,
    required this.welcome,
  });

  final Locale value;
  final String title;
  final String subtitle;
  final String welcome;

  @override
  Widget build(BuildContext context) {
    final RadioGroupRegistry<Locale>? group = RadioGroup.maybeOf<Locale>(context);
    final bool selected = group?.groupValue == value;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => group?.onChanged(value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const .symmetric(
          horizontal: AppSpacing.s16,
          vertical: AppSpacing.s8,
        ),
        decoration: ShapeDecoration(
          shape: RoundedSuperellipseBorder(
            borderRadius: .circular(AppSpacing.s12),
            side: BorderSide(
              color: selected ? context.primary : context.borderColors.strong,
              width: selected ? 1.5 : 1,
            ),
          ),
          color: selected
              ? context.primary.withAlpha(15)
              : context.primary.withAlpha(5),
        ),
        child: Row(
          spacing: AppSpacing.s12,
          children: [
            Radio<Locale>(value: value),
            Expanded(
              child: Column(
                spacing: AppSpacing.s6,
                crossAxisAlignment: .start,
                children: [
                  Text(title, style: context.s18.medium),
                  Text(
                    subtitle,
                    style: context.s14.regular.withColor(
                      context.textColors.secondary,
                    ),
                  ),
                  Text(
                    welcome,
                    style: context.s16.bold.withColor(context.primary),
                  ),
                ],
              ),
            ),
            Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                color: context.primary.withAlpha(50),
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.language, color: context.primary, size: 22),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoNote extends StatelessWidget {
  const _InfoNote({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const .all(AppSpacing.s16),
      decoration: BoxDecoration(
        color: context.primary.withAlpha(10),
        borderRadius: .circular(AppRadius.r12),
        border: .all(color: context.borderColors.normal),
      ),
      child: Row(
        spacing: AppSpacing.s12,
        children: [
          Icon(Icons.error_outline_rounded, color: context.primary, size: 28),
          Expanded(
            child: Text(
              text,
              style: context.s14.regular.withColor(
                context.textColors.secondary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}