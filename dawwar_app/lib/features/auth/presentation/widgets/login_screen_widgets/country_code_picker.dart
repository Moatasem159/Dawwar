import 'package:dawwar_app/core/l10n/localizations_extension.dart';
import 'package:dawwar_app/core/theme/sizes/spacing.dart';
import 'package:dawwar_app/core/theme/themes_extension.dart';
import 'package:dawwar_app/core/utils/app_icons.dart';
import 'package:dawwar_app/core/widgets/custom_bottom_sheet.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class CountryCode {
  final String name;
  final String code;
  final String iso;
  final String flag;

  const CountryCode({
    required this.name,
    required this.code,
    required this.iso,
    required this.flag,
  });
}

const List<CountryCode> kCountryCodes = [
  CountryCode(name: 'Egypt', code: '+20', iso: 'EG', flag: '🇪🇬'),
  CountryCode(name: 'Bahrain', code: '+973', iso: 'BH', flag: '🇧🇭'),
  CountryCode(name: 'Saudi Arabia', code: '+966', iso: 'SA', flag: '🇸🇦'),
  CountryCode(name: 'Kuwait', code: '+965', iso: 'KW', flag: '🇰🇼'),
  CountryCode(
    name: 'United Arab Emirates',
    code: '+971',
    iso: 'AE',
    flag: '🇦🇪',
  ),
  CountryCode(name: 'Qatar', code: '+974', iso: 'QA', flag: '🇶🇦'),
  CountryCode(name: 'Oman', code: '+968', iso: 'OM', flag: '🇴🇲'),
  CountryCode(name: 'Jordan', code: '+962', iso: 'JO', flag: '🇯🇴'),
  CountryCode(name: 'Lebanon', code: '+961', iso: 'LB', flag: '🇱🇧'),
  CountryCode(name: 'Iraq', code: '+964', iso: 'IQ', flag: '🇮🇶'),
  CountryCode(name: 'Syria', code: '+963', iso: 'SY', flag: '🇸🇾'),
  CountryCode(name: 'Libya', code: '+218', iso: 'LY', flag: '🇱🇾'),
  CountryCode(name: 'Tunisia', code: '+216', iso: 'TN', flag: '🇹🇳'),
  CountryCode(name: 'Algeria', code: '+213', iso: 'DZ', flag: '🇩🇿'),
  CountryCode(name: 'Morocco', code: '+212', iso: 'MA', flag: '🇲🇦'),
  CountryCode(name: 'Sudan', code: '+249', iso: 'SD', flag: '🇸🇩'),
  CountryCode(name: 'United States', code: '+1', iso: 'US', flag: '🇺🇸'),
  CountryCode(name: 'United Kingdom', code: '+44', iso: 'GB', flag: '🇬🇧'),
  CountryCode(name: 'Germany', code: '+49', iso: 'DE', flag: '🇩🇪'),
  CountryCode(name: 'France', code: '+33', iso: 'FR', flag: '🇫🇷'),
  CountryCode(name: 'Turkey', code: '+90', iso: 'TR', flag: '🇹🇷'),
  CountryCode(name: 'India', code: '+91', iso: 'IN', flag: '🇮🇳'),
  CountryCode(name: 'Pakistan', code: '+92', iso: 'PK', flag: '🇵🇰'),
  CountryCode(name: 'Russia', code: '+7', iso: 'RU', flag: '🇷🇺'),
  CountryCode(name: 'China', code: '+86', iso: 'CN', flag: '🇨🇳'),
  CountryCode(name: 'Japan', code: '+81', iso: 'JP', flag: '🇯🇵'),
  CountryCode(name: 'South Korea', code: '+82', iso: 'KR', flag: '🇰🇷'),
  CountryCode(name: 'Canada', code: '+1', iso: 'CA', flag: '🇨🇦'),
  CountryCode(name: 'Australia', code: '+61', iso: 'AU', flag: '🇦🇺'),
  CountryCode(name: 'Brazil', code: '+55', iso: 'BR', flag: '🇧🇷'),
];

class CountryCodePicker extends StatefulWidget {
  final ValueChanged<CountryCode>? onChanged;
  final CountryCode initialValue;

  const CountryCodePicker({
    super.key,
    this.onChanged,
    required this.initialValue,
  });

  @override
  State<CountryCodePicker> createState() => _CountryCodePickerState();
}

class _CountryCodePickerState extends State<CountryCodePicker> {
  late CountryCode _selected;

  @override
  void initState() {
    super.initState();
    _selected = kCountryCodes.first;
  }

  Future<void> _openSheet() async {
    final result = await showModalBottomSheet<CountryCode>(
      context: context,
      isScrollControlled: true,
      builder: (_) => DraggableScrollableSheet(
        initialChildSize: 0.5,
        minChildSize: 0.4,
        maxChildSize: 0.92,
        expand: false,
        builder: (_, scrollCtrl) =>
            _CountryPickerSheet(selected: _selected, countries: kCountryCodes),
      ),
    );

    if (result != null) {
      setState(() => _selected = result);
      widget.onChanged?.call(result);
    }
  }

  @override
  Widget build(BuildContext context) {
    return CountryCodeButton(selected: _selected, onTap: _openSheet);
  }
}

class CountryCodeButton extends StatelessWidget {
  final CountryCode selected;
  final VoidCallback onTap;

  const CountryCodeButton({
    super.key,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 56,
        padding: const .symmetric(horizontal: AppSpacing.s8),
        decoration: BoxDecoration(
          color:context.colorScheme.surfaceContainer,
          borderRadius: .circular(AppSpacing.s12),
          border: .all(color: context.borderColors.normal),
        ),
        child: Row(
          spacing: 8,
          mainAxisAlignment: .center,
          children: [
            Text(selected.code, style: context.s16.regular),
            Text(selected.flag, style: context.s16.regular),
          ],
        ),
      ),
    );
  }
}

class _CountryPickerSheet extends StatefulWidget {
  final CountryCode selected;
  final List<CountryCode> countries;

  const _CountryPickerSheet({required this.selected, required this.countries});

  @override
  State<_CountryPickerSheet> createState() => _CountryPickerSheetState();
}

class _CountryPickerSheetState extends State<_CountryPickerSheet> {
  late List<CountryCode> _filtered;
  late final TextEditingController _searchCtrl;

  @override
  void initState() {
    super.initState();
    _searchCtrl = TextEditingController();
    _filtered = widget.countries;
    _searchCtrl.addListener(_onSearch);
  }

  void _onSearch() {
    final q = _searchCtrl.text.toLowerCase();
    setState(() {
      _filtered = widget.countries
          .where(
            (c) =>
                c.name.toLowerCase().contains(q) ||
                c.code.contains(q) ||
                c.iso.toLowerCase().contains(q),
          )
          .toList();
    });
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CustomBottomSheet(
      body: Column(
        spacing: AppSpacing.s12,
        children: [
          SearchBar(
            controller: _searchCtrl,
            hintText: context.l10n.searchCountryOrCode,
            trailing: [
              Padding(
                padding: const .symmetric(horizontal: AppSpacing.s12),
                child: Icon(
                  AppIcons.search,
                  color: context.colorScheme.onSurface,
                ),
              ),
            ],
            onTapOutside: (event) =>
                FocusManager.instance.primaryFocus?.unfocus(),
          ),
          Expanded(
            child: _filtered.isEmpty
                ? Center(child: Text(context.l10n.noResult))
                : ListView.builder(
                    itemCount: _filtered.length,
                    itemExtent: 50,
                    itemBuilder: (context, i) {
                      final c = _filtered[i];
                      final isSelected =
                          c.iso == widget.selected.iso &&
                          c.code == widget.selected.code;
                      return InkWell(
                        onTap: () => context.pop(c),
                        child: Row(
                          spacing: 8,
                          children: [
                            Text(c.flag, style: context.s24.regular),
                            Expanded(
                              child: Text(
                                c.name,
                                style: isSelected
                                    ? context.s16.bold
                                    : context.s16.regular,
                              ),
                            ),
                            Text(
                              c.code,
                              style: isSelected
                                  ? context.s16.bold
                                  : context.s16.regular,
                            ),
                            if (isSelected)
                              const Icon(AppIcons.check, size: 18),
                          ],
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}