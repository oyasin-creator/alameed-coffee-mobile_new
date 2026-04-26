import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:alameed_coffee_mobile_new/core/theme/app_colors.dart';

/// A data class representing a country dialling code entry.
class AlameedCountry {
  const AlameedCountry({
    required this.dialCode,
    required this.flagAssetPath,
    required this.name,
  });

  final String dialCode;

  /// 24×24 SVG or PNG asset path for the flag.
  final String flagAssetPath;
  final String name;
}

/// Standard Jordan dialling code — the default used in the Figma design.
/// Set [flagAssetPath] to your flag SVG/PNG once the asset is available.
const AlameedCountry kJordanCountry = AlameedCountry(
  dialCode: '+962',
  flagAssetPath: '', // Asset not yet available — renders blue placeholder.
  name: 'Jordan',
);

/// A branded phone-number field matching the Al Ameed Figma design system.
///
/// Renders a **country code picker** (flag + dial code + chevron) alongside
/// a **number text field**, both sharing the same 48px height and Figma border
/// states (default / filled / error).
class AlameedPhoneField extends StatefulWidget {
  const AlameedPhoneField({
    super.key,
    this.label,
    this.hint = 'Add number',
    this.controller,
    this.focusNode,
    this.selectedCountry = kJordanCountry,
    this.isRequired = false,
    this.errorText,
    this.onCountryTap,
    this.onChanged,
    this.onSubmitted,
    this.textInputAction = TextInputAction.done,
    this.enabled = true,
  });

  final String? label;
  final String hint;
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final AlameedCountry selectedCountry;
  final bool isRequired;
  final String? errorText;
  final VoidCallback? onCountryTap;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final TextInputAction textInputAction;
  final bool enabled;

  @override
  State<AlameedPhoneField> createState() => _AlameedPhoneFieldState();
}

class _AlameedPhoneFieldState extends State<AlameedPhoneField> {
  late final FocusNode _focusNode;
  late final TextEditingController _controller;
  bool _hasFocus = false;
  bool _hasValue = false;

  static const TextStyle _fieldTextStyle = TextStyle(
    fontFamily: 'Rubik',
    fontWeight: FontWeight.w400,
    fontSize: 14,
    height: 1.29,
    letterSpacing: 0.14,
  );

  static const TextStyle _labelStyle = TextStyle(
    fontFamily: 'Rubik',
    fontWeight: FontWeight.w400,
    fontSize: 14,
    height: 1.29,
    letterSpacing: 0.14,
    color: AppColors.darkGrey,
  );

  @override
  void initState() {
    super.initState();
    _focusNode  = widget.focusNode ?? FocusNode();
    _controller = widget.controller ?? TextEditingController();
    _hasValue   = _controller.text.isNotEmpty;
    _focusNode.addListener(_onFocusChange);
    _controller.addListener(_onTextChange);
  }

  void _onFocusChange() {
    if (mounted) setState(() => _hasFocus = _focusNode.hasFocus);
  }

  void _onTextChange() {
    final hasValue = _controller.text.isNotEmpty;
    if (hasValue != _hasValue && mounted) setState(() => _hasValue = hasValue);
  }

  Color get _borderColour {
    if (widget.errorText != null) return AppColors.error;
    if (_hasFocus || _hasValue)   return AppColors.grey200;
    return AppColors.grey100;
  }

  @override
  void dispose() {
    if (widget.focusNode == null)  _focusNode.dispose();
    if (widget.controller == null) _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool isError = widget.errorText != null;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ── Label ─────────────────────────────────────────────────────────
        if (widget.label != null) ...[
          Padding(
            padding: const EdgeInsets.only(left: 8, bottom: 4),
            child: Text.rich(
              TextSpan(
                children: [
                  TextSpan(text: widget.label, style: _labelStyle),
                  if (widget.isRequired)
                    const TextSpan(
                      text: ' *',
                      style: TextStyle(
                        fontFamily: 'Rubik',
                        fontWeight: FontWeight.w400,
                        fontSize: 14,
                        height: 1.29,
                        letterSpacing: 0.14,
                        color: AppColors.primary,
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],

        // ── Country picker + Number field row ──────────────────────────────
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // ── Country code picker ────────────────────────────────────────
            GestureDetector(
              onTap: widget.onCountryTap,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 150),
                height: 48,
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: _borderColour),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Flag
                    _FlagWidget(
                      assetPath: widget.selectedCountry.flagAssetPath,
                    ),
                    const SizedBox(width: 12),
                    // Dial code + arrow
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          widget.selectedCountry.dialCode,
                          style: _fieldTextStyle.copyWith(
                            color: isError ? AppColors.error : AppColors.darkGrey,
                          ),
                        ),
                        const SizedBox(width: 4),
                        // Chevron — ic_arrow_down
                        SvgPicture.asset(
                          'assets/icons/interactive/ic_arrow_down.svg',
                          width: 16,
                          height: 16,
                          colorFilter: ColorFilter.mode(
                            isError ? AppColors.error : AppColors.textSecondary,
                            BlendMode.srcIn,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(width: 8),

            // ── Phone number text field ────────────────────────────────────
            Expanded(
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 150),
                height: 48,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: _borderColour),
                ),
                child: TextField(
                  controller: _controller,
                  focusNode: _focusNode,
                  keyboardType: TextInputType.phone,
                  textInputAction: widget.textInputAction,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  enabled: widget.enabled,
                  onChanged: widget.onChanged,
                  onSubmitted: widget.onSubmitted,
                  style: _fieldTextStyle.copyWith(
                    color: isError ? AppColors.error : AppColors.darkGrey,
                  ),
                  decoration: InputDecoration(
                    isDense: true,
                    contentPadding: const EdgeInsets.only(
                      top: 8,
                      left: 16,
                      right: 8,
                      bottom: 8,
                    ),
                    hintText: widget.hint,
                    hintStyle: _fieldTextStyle.copyWith(
                      color: isError ? AppColors.error : AppColors.textTertiary,
                    ),
                    enabledBorder:      InputBorder.none,
                    focusedBorder:      InputBorder.none,
                    disabledBorder:     InputBorder.none,
                    errorBorder:        InputBorder.none,
                    focusedErrorBorder: InputBorder.none,
                    // Error icon
                    suffixIcon: isError
                        ? const Padding(
                            padding: EdgeInsets.all(8),
                            child: Icon(
                              Icons.error_outline_rounded,
                              size: 16,
                              color: AppColors.error,
                            ),
                          )
                        : null,
                  ),
                ),
              ),
            ),
          ],
        ),

        // ── Error text ─────────────────────────────────────────────────────
        if (isError) ...[
          const SizedBox(height: 4),
          Padding(
            padding: const EdgeInsets.only(left: 8),
            child: Text(
              widget.errorText!,
              style: const TextStyle(
                fontFamily: 'Rubik',
                fontWeight: FontWeight.w400,
                fontSize: 12,
                height: 1.33,
                letterSpacing: 0.12,
                color: AppColors.error,
              ),
            ),
          ),
        ],
      ],
    );
  }
}

/// Internal flag thumbnail — tries SVG/PNG asset, falls back safely to a
/// coloured placeholder. Renders placeholder immediately when [assetPath] is
/// empty so no asset-load exception is ever thrown.
class _FlagWidget extends StatelessWidget {
  const _FlagWidget({required this.assetPath});
  final String assetPath;

  @override
  Widget build(BuildContext context) {
    // Empty path → show placeholder immediately without attempting to load.
    if (assetPath.isEmpty) {
      return const SizedBox(
        width: 24,
        height: 24,
        child: ClipRRect(
          borderRadius: BorderRadius.all(Radius.circular(2)),
          child: _FlagPlaceholder(),
        ),
      );
    }

    return SizedBox(
      width: 24,
      height: 24,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(2),
        child: assetPath.endsWith('.svg')
            ? SvgPicture.asset(
                assetPath,
                width: 24,
                height: 24,
                fit: BoxFit.cover,
                placeholderBuilder: (_) => const _FlagPlaceholder(),
              )
            : Image.asset(
                assetPath,
                width: 24,
                height: 24,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => const _FlagPlaceholder(),
              ),
      ),
    );
  }
}

/// Blue rounded-rect flag placeholder (matches Figma's design placeholder).
class _FlagPlaceholder extends StatelessWidget {
  const _FlagPlaceholder();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 24,
      height: 24,
      decoration: BoxDecoration(
        color: const Color(0xFF0D65D9),
        borderRadius: BorderRadius.circular(2),
      ),
    );
  }
}
