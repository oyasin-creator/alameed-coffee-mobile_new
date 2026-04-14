import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:alameed_coffee_mobile_new/core/theme/app_colors.dart';

/// A branded text field matching the Al Ameed Figma design system.
///
/// ## States
/// | State   | Border colour      | Text colour            |
/// |---------|-------------------|------------------------|
/// | Default | `#E8E8E8` grey-100 | `#8F8F8F` tertiary (hint) |
/// | Filled  | `#D0D1D0` grey-200 | `#2E2F2E` dark primary |
/// | Error   | `#CE0E2D` brand red | `#CE0E2D` (hint + value) |
///
/// ## Specs (Figma)
/// - Container height: 48px
/// - Border radius: 12px
/// - Padding: top 8 · left 16 · right 8 · bottom 8
/// - Label: 14px Regular, Rubik, left 8px offset, bottom 4px gap
/// - Required asterisk: brand red `#CE0E2D`
/// - Trailing error icon: 16×16 in 8px padding
///
/// Usage:
/// ```dart
/// AlamedTextField(
///   label: 'First name',
///   hint: 'Add first name',
///   isRequired: true,
///   controller: _nameCtrl,
///   errorText: 'Name is required',
/// )
/// ```
class AlamedTextField extends StatefulWidget {
  const AlamedTextField({
    super.key,
    this.label,
    this.hint,
    this.controller,
    this.focusNode,
    this.isRequired = false,
    this.errorText,
    this.helperText,
    this.trailingSvgPath,
    this.leadingSvgPath,
    this.onTrailingTap,
    this.onLeadingTap,
    this.keyboardType,
    this.textInputAction,
    this.inputFormatters,
    this.onChanged,
    this.onSubmitted,
    this.obscureText = false,
    this.enabled = true,
    this.readOnly = false,
    this.maxLines = 1,
    this.minLines,
    this.autofocus = false,
    this.autocorrect = true,
  });

  /// Optional label displayed above the field.
  final String? label;

  /// Hint / placeholder text.
  final String? hint;

  final TextEditingController? controller;
  final FocusNode? focusNode;

  /// Appends a red `*` to the label when `true`.
  final bool isRequired;

  /// When non-null the field enters the **error** state.
  final String? errorText;

  /// Optional helper text below the field (normal state).
  final String? helperText;

  /// Trailing icon SVG asset path (e.g. `assets/icons/interactive/ic_arrow_down.svg`).
  final String? trailingSvgPath;

  /// Leading icon SVG asset path.
  final String? leadingSvgPath;

  final VoidCallback? onTrailingTap;
  final VoidCallback? onLeadingTap;

  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final List<TextInputFormatter>? inputFormatters;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final bool obscureText;
  final bool enabled;
  final bool readOnly;
  final int maxLines;
  final int? minLines;
  final bool autofocus;
  final bool autocorrect;

  @override
  State<AlamedTextField> createState() => _AlamedTextFieldState();
}

class _AlamedTextFieldState extends State<AlamedTextField> {
  late final FocusNode _focusNode;
  late final TextEditingController _controller;
  bool _hasFocus  = false;
  bool _hasValue  = false;

  // ── Figma colour tokens ────────────────────────────────────────────────────
  static const Color _borderDefault = AppColors.grey100;   // #E8E8E8
  static const Color _borderFilled  = AppColors.grey200;   // #D0D1D0
  static const Color _borderError   = AppColors.error;     // #CE0E2D
  static const Color _labelColour   = AppColors.darkGrey;  // #2E2F2E
  static const Color _hintColour    = AppColors.textTertiary; // #8F8F8F
  static const Color _valueColour   = AppColors.darkGrey;  // #2E2F2E
  static const Color _errorText     = AppColors.error;     // #CE0E2D
  static const Color _requiredStar  = AppColors.primary;   // #CE0E2D

  static const TextStyle _labelStyle = TextStyle(
    fontFamily: 'Rubik',
    fontWeight: FontWeight.w400,
    fontSize: 14,
    height: 1.29,
    letterSpacing: 0.14,
    color: _labelColour,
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
    if (hasValue != _hasValue && mounted) {
      setState(() => _hasValue = hasValue);
    }
  }

  Color get _borderColour {
    if (widget.errorText != null) return _borderError;
    if (_hasFocus || _hasValue)   return _borderFilled;
    return _borderDefault;
  }

  Color get _activeHintColour =>
      widget.errorText != null ? _errorText : _hintColour;

  @override
  void dispose() {
    if (widget.focusNode == null)  _focusNode.dispose();
    if (widget.controller == null) _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
                        color: _requiredStar,
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],

        // ── Input container ────────────────────────────────────────────────
        AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          height: widget.maxLines > 1 ? null : 48,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: _borderColour),
          ),
          child: TextField(
            controller: _controller,
            focusNode: _focusNode,
            keyboardType: widget.keyboardType,
            textInputAction: widget.textInputAction,
            inputFormatters: widget.inputFormatters,
            obscureText: widget.obscureText,
            enabled: widget.enabled,
            readOnly: widget.readOnly,
            maxLines: widget.obscureText ? 1 : widget.maxLines,
            minLines: widget.minLines,
            autofocus: widget.autofocus,
            autocorrect: widget.autocorrect,
            onChanged: widget.onChanged,
            onSubmitted: widget.onSubmitted,
            style: TextStyle(
              fontFamily: 'Rubik',
              fontWeight: FontWeight.w400,
              fontSize: 14,
              height: 1.29,
              letterSpacing: 0.14,
              color: widget.errorText != null ? _errorText : _valueColour,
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
              hintStyle: TextStyle(
                fontFamily: 'Rubik',
                fontWeight: FontWeight.w400,
                fontSize: 14,
                height: 1.29,
                letterSpacing: 0.14,
                color: _activeHintColour,
              ),
              // Suppress all Material default borders — we draw our own
              enabledBorder:  InputBorder.none,
              focusedBorder:  InputBorder.none,
              disabledBorder: InputBorder.none,
              errorBorder:    InputBorder.none,
              focusedErrorBorder: InputBorder.none,
              // ── Prefix icon ─────────────────────────────────────────────
              prefixIcon: widget.leadingSvgPath != null
                  ? GestureDetector(
                      onTap: widget.onLeadingTap,
                      child: Padding(
                        padding: const EdgeInsets.all(8),
                        child: SvgPicture.asset(
                          widget.leadingSvgPath!,
                          width: 16,
                          height: 16,
                          colorFilter: ColorFilter.mode(
                            widget.errorText != null
                                ? _errorText
                                : AppColors.textSecondary,
                            BlendMode.srcIn,
                          ),
                        ),
                      ),
                    )
                  : null,
              // ── Suffix icon ─────────────────────────────────────────────
              suffixIcon: _buildSuffix(),
            ),
          ),
        ),

        // ── Error / helper text ────────────────────────────────────────────
        if (widget.errorText != null) ...[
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
                color: _errorText,
              ),
            ),
          ),
        ] else if (widget.helperText != null) ...[
          const SizedBox(height: 4),
          Padding(
            padding: const EdgeInsets.only(left: 8),
            child: Text(
              widget.helperText!,
              style: const TextStyle(
                fontFamily: 'Rubik',
                fontWeight: FontWeight.w400,
                fontSize: 12,
                height: 1.33,
                letterSpacing: 0.12,
                color: AppColors.textSecondary,
              ),
            ),
          ),
        ],
      ],
    );
  }

  Widget? _buildSuffix() {
    // Error takes priority: show error icon
    if (widget.errorText != null) {
      return const Padding(
        padding: EdgeInsets.all(8),
        child: Icon(
          Icons.error_outline_rounded,
          size: 16,
          color: _errorText,
        ),
      );
    }
    // Custom trailing SVG
    if (widget.trailingSvgPath != null) {
      return GestureDetector(
        onTap: widget.onTrailingTap,
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: SvgPicture.asset(
            widget.trailingSvgPath!,
            width: 16,
            height: 16,
            colorFilter: const ColorFilter.mode(
              AppColors.textSecondary,
              BlendMode.srcIn,
            ),
          ),
        ),
      );
    }
    return null;
  }
}
