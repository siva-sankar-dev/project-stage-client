// ------------------------------------------------------------ //
//  auth_phone_field.dart
//
//  Created by Siva Sankar on 2026-01-13.
// ------------------------------------------------------------ //

import 'package:flutter/services.dart';
import 'package:declar_ui/declar_ui.dart';

const List<CountryCode> _countries = [CountryCode('India', '+91', '🇮🇳')];

class CountryCode {
  final String code;
  final String dialCode;
  final String flag;

  const CountryCode(this.code, this.dialCode, this.flag);
}

class AuthPhoneField extends StatefulWidget {
  final ValueChanged<String> onChanged;

  const AuthPhoneField({super.key, required this.onChanged});

  @override
  State<AuthPhoneField> createState() => _AuthPhoneFieldState();
}

class _AuthPhoneFieldState extends State<AuthPhoneField> {
  final TextEditingController _controller = TextEditingController();
  CountryCode _selected = _countries.first;
  String? _error;

  void _onPhoneChanged(String value) {
    final digits = value.replaceAll(RegExp(r'\D'), '');

    if (digits.length < 6) {
      _error = 'Enter a valid phone number';
    } else {
      _error = null;
    }

    widget.onChanged('${_selected.dialCode}$digits');
    setState(() {});
  }

  void _pickCountry() async {
    final selected = await showModalBottomSheet<CountryCode>(
      context: context,
      shape: RoundedRectangleBorder(borderRadius: DRadius.largeRadius),
      builder: (_) => const _CountryPicker(),
    );

    if (selected != null) {
      setState(() => _selected = selected);
      _onPhoneChanged(_controller.text);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, [
      Text('Phone number', style: context.textTheme.labelLarge),

      const SizedBox(height: DSpacing.small),

      TextField(
        controller: _controller,
        keyboardType: TextInputType.phone,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        onChanged: _onPhoneChanged,

        decoration: InputDecoration(
          errorText: _error,
          hintText: 'Enter phone number',
          border: OutlineInputBorder(borderRadius: DRadius.mediumRadius),
          enabledBorder: OutlineInputBorder(
            borderRadius: DRadius.mediumRadius,
            borderSide: BorderSide(color: context.colorScheme.outline),
          ),
          fillColor: context.colorScheme.surfaceContainer,
          filled: true,
          prefixIcon: GestureDetector(
            onTap: _pickCountry,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(mainAxisSize: MainAxisSize.min, [
                Text(_selected.flag, style: const TextStyle(fontSize: 18)),
                const SizedBox(width: 6),
                Text(_selected.dialCode, style: context.textTheme.bodyMedium),
                const Icon(Icons.arrow_drop_down),
              ]),
            ),
          ),
        ),
      ),
    ]);
  }
}

class _CountryPicker extends StatelessWidget {
  const _CountryPicker();

  static const double _tileHeight = 56;
  static const double _headerHeight = 64;
  static const int _maxVisibleItems = 6;

  @override
  Widget build(BuildContext context) {
    final int itemCount = _countries.length;

    final double sheetHeight =
        (_tileHeight *
            (itemCount > _maxVisibleItems ? _maxVisibleItems : itemCount)) +
        _headerHeight +
        MediaQuery.of(context).padding.bottom;

    return SafeArea(
      top: false,
      bottom: false,
      child: Container(
        height: sheetHeight,
        decoration: BoxDecoration(
          color: context.colorScheme.surfaceContainerHigh,
          borderRadius: .vertical(top: .circular(DRadius.bottomSheet)),
          border: Border(top: BorderSide(color: context.colorScheme.outline)),
        ),
        child: Column([
          // ── Drag Handle ──
          const SizedBox(height: 8),
          Container(
            width: 36,
            height: 4,
            decoration: BoxDecoration(
              color: context.colorScheme.outline.withValues(alpha: 0.6),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 12),

          // ── Title ──
          Text('Select country', style: context.textTheme.titleMedium),

          const SizedBox(height: 12),

          // ── List ──
          Expanded(
            child: ListView.builder(
              physics: itemCount > _maxVisibleItems
                  ? const BouncingScrollPhysics()
                  : const NeverScrollableScrollPhysics(),
              itemCount: itemCount,
              itemBuilder: (context, index) {
                final country = _countries[index];

                return Container(
                  height: _tileHeight,
                  decoration: BoxDecoration(
                    color: context.colorScheme.surfaceContainer,
                    borderRadius: DRadius.cardRadius,
                  ),
                  child: ListTile(
                    leading: Text(
                      country.flag,
                      style: const TextStyle(fontSize: 20),
                    ),
                    title: Text(country.code),
                    trailing: Text(
                      country.dialCode,
                      style: context.textTheme.bodyMedium,
                    ),
                    onTap: () => Navigator.pop(context, country),
                  ),
                ).padding(horizontal: DSpacing.medium);
              },
            ),
          ),
        ]),
      ),
    );
  }
}
