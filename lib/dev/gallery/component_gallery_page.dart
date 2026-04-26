import 'package:flutter/material.dart';

import 'package:alameed_coffee_mobile_new/core/theme/app_colors.dart';
import 'package:alameed_coffee_mobile_new/shared/widgets/badges/badges.dart';
import 'package:alameed_coffee_mobile_new/shared/widgets/buttons/buttons.dart';
import 'package:alameed_coffee_mobile_new/shared/widgets/controls/controls.dart';
import 'package:alameed_coffee_mobile_new/shared/widgets/inputs/inputs.dart';
import 'package:alameed_coffee_mobile_new/shared/widgets/navigation/navigation.dart';

/// Component gallery — live visual showcase for every shared Alameed widget.
///
/// **Dev-only.** Navigate to `/dev/gallery` in debug builds to review the
/// design-system components without needing a full feature integration.
/// Must NOT be routable in release builds.
class ComponentGalleryPage extends StatefulWidget {
  const ComponentGalleryPage({super.key});

  @override
  State<ComponentGalleryPage> createState() => _ComponentGalleryPageState();
}

class _ComponentGalleryPageState extends State<ComponentGalleryPage> {
  // ── State ──────────────────────────────────────────────────────────────────
  int _navIndex = 0;

  // Controls
  bool _checkA = false;
  bool _checkB = true;
  bool _toggleA = false;
  bool _toggleB = true;
  String _radio = 'a';

  // Stepper
  int _qty = 2;

  // Tabs / badges
  int _toggleTabIndex = 0;
  int _menuTabIndex   = 0;
  int _filterIndex    = 0;

  // Input controllers
  final _nameCtrl  = TextEditingController();
  final _errorCtrl = TextEditingController(text: 'bad.value');
  final _phoneCtrl = TextEditingController();

  // Active filter chips
  final _chips = ['Coffee', '<10km', 'Drive-thru'];

  @override
  void dispose() {
    _nameCtrl.dispose();
    _errorCtrl.dispose();
    _phoneCtrl.dispose();
    super.dispose();
  }

  // ── Helpers ────────────────────────────────────────────────────────────────

  Widget _header(String title, {String? sub}) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontFamily: 'Rubik',
              fontWeight: FontWeight.w600,
              fontSize: 18,
              color: AppColors.darkGrey,
              letterSpacing: -0.3,
            ),
          ),
          if (sub != null) ...[
            const SizedBox(height: 3),
            Text(
              sub,
              style: const TextStyle(
                fontFamily: 'Rubik',
                fontSize: 12,
                color: AppColors.textTertiary,
              ),
            ),
          ],
          const SizedBox(height: 14),
        ],
      );

  Widget _divider() => const Padding(
        padding: EdgeInsets.symmetric(vertical: 28),
        child: Divider(color: AppColors.grey100, thickness: 1),
      );

  Widget _card({required Widget child}) => Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: const [
            BoxShadow(
              color: Color(0x0C000000),
              blurRadius: 20,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: child,
      );

  Widget _label(String text) => Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Text(
          text,
          style: const TextStyle(
            fontFamily: 'Rubik',
            fontSize: 11,
            letterSpacing: 0.5,
            color: AppColors.textTertiary,
          ),
        ),
      );

  Widget _group(String label, List<Widget> children) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _label(label),
          Wrap(spacing: 12, runSpacing: 12, children: children),
        ],
      );

  // ── Build ──────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F5F3),
      body: SafeArea(
        bottom: false,
        child: Stack(
          children: [
            // ── Scrollable content ───────────────────────────────────────────
            ListView(
              padding: const EdgeInsets.fromLTRB(20, 24, 20, 180),
              children: [
                // Page title
                const Text(
                  'Component\nGallery',
                  style: TextStyle(
                    fontFamily: 'Rubik',
                    fontWeight: FontWeight.w700,
                    fontSize: 34,
                    color: AppColors.darkGrey,
                    letterSpacing: -1.2,
                    height: 1.1,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Live preview of every shared Alameed widget.',
                  style: TextStyle(
                    fontFamily: 'Rubik',
                    fontSize: 13,
                    color: AppColors.textTertiary,
                  ),
                ),

                _divider(),

                // ═══════════════════════════════════════════════════════════
                // 1. PRIMARY BUTTONS
                // ═══════════════════════════════════════════════════════════
                _header('AlameedButton', sub: 'Full-width CTA — filled · outlined · ghost'),
                _card(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _label('FILLED (default)'),
                      AlameedButton(label: 'Order Now', onPressed: () {}),
                      const SizedBox(height: 16),
                      _label('OUTLINED'),
                      AlameedButton(
                        label: 'View Menu',
                        style: AlameedButtonStyle.outlined,
                        onPressed: () {},
                      ),
                      const SizedBox(height: 16),
                      _label('GHOST'),
                      AlameedButton(
                        label: 'Skip',
                        style: AlameedButtonStyle.ghost,
                        onPressed: () {},
                      ),
                      const SizedBox(height: 16),
                      _label('EXPERIENCE RED — filled'),
                      AlameedButton(
                        label: 'Redeem',
                        variant: AlameedButtonVariant.experienceRed,
                        onPressed: () {},
                      ),
                      const SizedBox(height: 16),
                      _label('DISABLED'),
                      const AlameedButton(label: 'Unavailable', onPressed: null),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // ═══════════════════════════════════════════════════════════
                // 2. SMALL BUTTONS
                // ═══════════════════════════════════════════════════════════
                _header(
                  'Small & Cursory Buttons',
                  sub: 'AlameedSmallButton · AlameedCursoryButton',
                ),
                _card(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _group('SMALL BUTTON — label + icon', [
                        AlameedSmallButton(
                          label: 'Reorder',
                          iconPath:
                              'assets/icons/interactive/ic_reorder.svg',
                          onPressed: () {},
                        ),
                        AlameedSmallButton(
                          label: 'Reorder',
                          iconPath:
                              'assets/icons/interactive/ic_reorder.svg',
                          variant: AlameedSmallButtonVariant.experienceRed,
                          onPressed: () {},
                        ),
                      ]),
                      const SizedBox(height: 16),
                      _group('SMALL BUTTON — icon only', [
                        AlameedSmallButton.iconOnly(
                          iconPath: 'assets/icons/interactive/ic_trash.svg',
                          onPressed: () {},
                        ),
                        AlameedSmallButton.iconOnly(
                          iconPath: 'assets/icons/interactive/ic_add.svg',
                          elevated: true,
                          onPressed: () {},
                        ),
                      ]),
                      const SizedBox(height: 16),
                      _group('CURSORY (filter/tag)', [
                        AlameedCursoryButton(
                          label: 'Hot',
                          variant: AlameedCursoryButtonVariant.grey,
                          onPressed: () {},
                        ),
                        AlameedCursoryButton(
                          label: 'Iced',
                          variant: AlameedCursoryButtonVariant.dark,
                          onPressed: () {},
                        ),
                        const AlameedCursoryButton(
                          label: 'Blended',
                          variant: AlameedCursoryButtonVariant.disabled,
                        ),
                        const AlameedCursoryButton.iconOnly(
                          iconPath:
                              'assets/icons/interactive/ic_arrow_down.svg',
                        ),
                      ]),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // ═══════════════════════════════════════════════════════════
                // 3. ICON BUTTONS
                // ═══════════════════════════════════════════════════════════
                _header('AlameedIconButton', sub: 'Circular icon buttons — primary · grey · glass'),
                _card(
                  child: _group('PRIMARY · GREY · GLASS', [
                    AlameedIconButton(
                      iconPath:
                          'assets/icons/interactive/ic_favorite_uncheked.svg',
                      variant: AlameedIconButtonVariant.primary,
                      onPressed: () {},
                    ),
                    AlameedIconButton(
                      iconPath: 'assets/icons/interactive/ic_like.svg',
                      variant: AlameedIconButtonVariant.grey,
                      onPressed: () {},
                    ),
                    AlameedIconButton(
                      iconPath: 'assets/icons/interactive/ic_reorder.svg',
                      variant: AlameedIconButtonVariant.glass,
                      onPressed: () {},
                    ),
                    // Smaller size (32px)
                    AlameedIconButton(
                      iconPath: 'assets/icons/interactive/ic_trash.svg',
                      variant: AlameedIconButtonVariant.grey,
                      size: 32,
                      iconSize: 16,
                      onPressed: () {},
                    ),
                  ]),
                ),

                const SizedBox(height: 20),

                // ═══════════════════════════════════════════════════════════
                // 4. STEPPER & ADD TO CART
                // ═══════════════════════════════════════════════════════════
                _header('Stepper & Add to Cart', sub: 'AlameedStepper · AlameedAddToCartButton'),
                _card(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _group('SM · MD · LG — value: $_qty', [
                        AlameedStepper(
                          value: _qty,
                          size: AlameedStepperSize.sm,
                          onDecrement: () =>
                              setState(() => _qty = (_qty - 1).clamp(1, 99)),
                          onIncrement: () =>
                              setState(() => _qty = (_qty + 1).clamp(1, 99)),
                        ),
                        AlameedStepper(
                          value: _qty,
                          size: AlameedStepperSize.md,
                          onDecrement: () =>
                              setState(() => _qty = (_qty - 1).clamp(1, 99)),
                          onIncrement: () =>
                              setState(() => _qty = (_qty + 1).clamp(1, 99)),
                        ),
                        AlameedStepper(
                          value: _qty,
                          size: AlameedStepperSize.lg,
                          onDecrement: () =>
                              setState(() => _qty = (_qty - 1).clamp(1, 99)),
                          onIncrement: () =>
                              setState(() => _qty = (_qty + 1).clamp(1, 99)),
                        ),
                      ]),
                      const SizedBox(height: 20),
                      _label('ADD TO CART BUTTON'),
                      AlameedAddToCartButton(
                        quantity: _qty,
                        price: '4.50 JD',
                        onDecrement: () =>
                            setState(() => _qty = (_qty - 1).clamp(1, 99)),
                        onIncrement: () =>
                            setState(() => _qty = (_qty + 1).clamp(1, 99)),
                        onPressed: () => ScaffoldMessenger.of(context)
                            .showSnackBar(const SnackBar(
                                content: Text('Added to cart!'))),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // ═══════════════════════════════════════════════════════════
                // 5. TOGGLE TAB
                // ═══════════════════════════════════════════════════════════
                _header('AlameedToggleTab', sub: 'Animated segmented control'),
                _card(
                  child: AlameedToggleTab(
                    tabs: const ['Delivery', 'Pickup', 'Dine-in'],
                    selectedIndex: _toggleTabIndex,
                    onChanged: (i) => setState(() => _toggleTabIndex = i),
                  ),
                ),

                _divider(),

                // ═══════════════════════════════════════════════════════════
                // 6. CONTROLS
                // ═══════════════════════════════════════════════════════════
                _header('Controls', sub: 'AlameedRadio · AlameedCheckbox · AlameedToggle'),
                _card(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _group('RADIO — large / small', [
                        AlameedRadio<String>(
                          value: 'a',
                          groupValue: _radio,
                          size: AlameedRadioSize.large,
                          onChanged: (v) =>
                              setState(() => _radio = v ?? _radio),
                        ),
                        AlameedRadio<String>(
                          value: 'b',
                          groupValue: _radio,
                          size: AlameedRadioSize.small,
                          onChanged: (v) =>
                              setState(() => _radio = v ?? _radio),
                        ),
                        AlameedRadio<String>(
                          value: 'c',
                          groupValue: _radio,
                          size: AlameedRadioSize.large,
                          onChanged: (v) =>
                              setState(() => _radio = v ?? _radio),
                        ),
                      ]),
                      const SizedBox(height: 20),
                      _group('CHECKBOX', [
                        AlameedCheckbox(
                          value: _checkA,
                          onChanged: (v) =>
                              setState(() => _checkA = v ?? false),
                        ),
                        AlameedCheckbox(
                          value: _checkB,
                          onChanged: (v) =>
                              setState(() => _checkB = v ?? false),
                        ),
                      ]),
                      const SizedBox(height: 20),
                      _group('TOGGLE', [
                        AlameedToggle(
                          value: _toggleA,
                          onChanged: (v) => setState(() => _toggleA = v),
                        ),
                        AlameedToggle(
                          value: _toggleB,
                          onChanged: (v) => setState(() => _toggleB = v),
                        ),
                      ]),
                    ],
                  ),
                ),

                _divider(),

                // ═══════════════════════════════════════════════════════════
                // 7. INPUT FIELDS
                // ═══════════════════════════════════════════════════════════
                _header('Input Fields',
                    sub: 'AlameedTextField · AlameedPhoneField'),
                _card(
                  child: Column(
                    children: [
                      AlameedTextField(
                        label: 'First name',
                        hint: 'Add first name',
                        isRequired: true,
                        controller: _nameCtrl,
                      ),
                      const SizedBox(height: 16),
                      AlameedTextField(
                        label: 'Email',
                        hint: 'you@example.com',
                        controller: _errorCtrl,
                        errorText: 'Please enter a valid email address',
                        trailingSvgPath:
                            'assets/icons/interactive/ic_arrow_down.svg',
                      ),
                      const SizedBox(height: 16),
                      const AlameedTextField(
                        label: 'Notes',
                        hint: 'Any special requests…',
                        maxLines: 3,
                        helperText: 'Optional — max 200 characters',
                      ),
                      const SizedBox(height: 16),
                      AlameedPhoneField(
                        label: 'Mobile number',
                        isRequired: true,
                        controller: _phoneCtrl,
                        selectedCountry: kJordanCountry,
                      ),
                    ],
                  ),
                ),

                _divider(),

                // ═══════════════════════════════════════════════════════════
                // 8. BADGES
                // ═══════════════════════════════════════════════════════════
                _header('Badges',
                    sub: 'filledTint · solid · outlined · primary · chip'),
                _card(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _group('FILLED TINT — selected / unselected', [
                        AlameedBadge(
                          label: 'Selected',
                          variant: AlameedBadgeVariant.filledTint,
                          isSelected: true,
                          onTap: () {},
                        ),
                        AlameedBadge(
                          label: 'Unselected',
                          variant: AlameedBadgeVariant.filledTint,
                          isSelected: false,
                          onTap: () {},
                        ),
                      ]),
                      const SizedBox(height: 14),
                      _group('OUTLINED — selected / unselected', [
                        AlameedBadge(
                          label: 'Selected',
                          variant: AlameedBadgeVariant.outlined,
                          isSelected: true,
                          onTap: () {},
                        ),
                        AlameedBadge(
                          label: 'Unselected',
                          variant: AlameedBadgeVariant.outlined,
                          isSelected: false,
                          onTap: () {},
                        ),
                      ]),
                      const SizedBox(height: 14),
                      _label('MENU TAB BAR — solid md (interactive)'),
                      AlameedBadgeRow(
                        labels: const [
                          'Drinks',
                          'Food',
                          'Ground',
                          'Gallery',
                          'Review',
                        ],
                        selectedIndex: _menuTabIndex,
                        variant: AlameedBadgeVariant.solid,
                        size: AlameedBadgeSize.md,
                        scrollable: true,
                        onChanged: (i) =>
                            setState(() => _menuTabIndex = i),
                      ),
                      const SizedBox(height: 14),
                      _label('FILTER TAB BAR — outlined sm (interactive)'),
                      AlameedBadgeRow(
                        labels: const ['All', 'Hot', 'Iced', 'Blended'],
                        selectedIndex: _filterIndex,
                        variant: AlameedBadgeVariant.outlined,
                        size: AlameedBadgeSize.sm,
                        spacing: 8,
                        onChanged: (i) =>
                            setState(() => _filterIndex = i),
                      ),
                      const SizedBox(height: 14),
                      _group('PRIMARY — action CTAs', [
                        AlameedBadge(
                          label: 'Add filters',
                          variant: AlameedBadgeVariant.primary,
                          leadingIconData: Icons.add,
                          onTap: () {},
                        ),
                        AlameedBadge(
                          label: 'Clear all',
                          variant: AlameedBadgeVariant.primary,
                          onTap: () {},
                        ),
                      ]),
                      const SizedBox(height: 14),
                      _label('ACTIVE CHIPS — tap × to remove'),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: _chips.isEmpty
                            ? [
                                const Text(
                                  'All chips removed.',
                                  style: TextStyle(
                                    fontFamily: 'Rubik',
                                    fontSize: 12,
                                    color: AppColors.textTertiary,
                                  ),
                                ),
                              ]
                            : _chips
                                .map(
                                  (chip) => AlameedBadge(
                                    key: ValueKey(chip),
                                    label: chip,
                                    variant: AlameedBadgeVariant.chip,
                                    leadingIconData: Icons.close,
                                    onLeadingTap: () =>
                                        setState(() => _chips.remove(chip)),
                                  ),
                                )
                                .toList(),
                      ),
                    ],
                  ),
                ),

                _divider(),

                // ═══════════════════════════════════════════════════════════
                // 9. BOTTOM NAV INFO
                // ═══════════════════════════════════════════════════════════
                _header(
                  'Bottom Navigation Bar',
                  sub: 'Active tab: ${_navIndex == 0 ? "Home" : _navIndex == 1 ? "Order" : _navIndex == 2 ? "Rewards" : "Tiers"} (index $_navIndex)',
                ),
                _card(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'The live nav bar is pinned at the bottom of this screen. '
                        'Tap tabs and the red FAB to interact.',
                        style: TextStyle(
                          fontFamily: 'Rubik',
                          fontSize: 13,
                          color: AppColors.textTertiary,
                          height: 1.5,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Active: index $_navIndex',
                        style: const TextStyle(
                          fontFamily: 'Rubik',
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            // ── Pinned bottom nav ───────────────────────────────────────────
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: AlameedBottomNavBar(
                currentIndex: _navIndex,
                onTabChanged: (i) => setState(() => _navIndex = i),
                onFabTap: () => ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Scan tapped!')),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
