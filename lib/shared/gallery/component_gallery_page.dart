import 'package:flutter/material.dart';

import 'package:alameed_coffee_mobile_new/core/theme/app_colors.dart';
import 'package:alameed_coffee_mobile_new/shared/widgets/badges/badges.dart';
import 'package:alameed_coffee_mobile_new/shared/widgets/buttons/buttons.dart';
import 'package:alameed_coffee_mobile_new/shared/widgets/controls/alameed_checkbox.dart';
import 'package:alameed_coffee_mobile_new/shared/widgets/controls/alameed_radio.dart';
import 'package:alameed_coffee_mobile_new/shared/widgets/controls/alameed_toggle.dart';
import 'package:alameed_coffee_mobile_new/shared/widgets/inputs/inputs.dart';
import 'package:alameed_coffee_mobile_new/shared/widgets/navigation/navigation.dart';

/// Component gallery — live visual showcase for every shared Alameed widget.
///
/// Navigate to `/gallery` to review all design-system components
/// without needing a full feature integration.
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
          color: Colors.white,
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
                _header('AlamedButton', sub: 'Full-width CTA — filled · outlined · ghost'),
                _card(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _label('FILLED (default)'),
                      AlamedButton(label: 'Order Now', onPressed: () {}),
                      const SizedBox(height: 16),
                      _label('OUTLINED'),
                      AlamedButton(
                        label: 'View Menu',
                        style: AlamedButtonStyle.outlined,
                        onPressed: () {},
                      ),
                      const SizedBox(height: 16),
                      _label('GHOST'),
                      AlamedButton(
                        label: 'Skip',
                        style: AlamedButtonStyle.ghost,
                        onPressed: () {},
                      ),
                      const SizedBox(height: 16),
                      _label('EXPERIENCE RED — filled'),
                      AlamedButton(
                        label: 'Redeem',
                        variant: AlamedButtonVariant.experienceRed,
                        onPressed: () {},
                      ),
                      const SizedBox(height: 16),
                      _label('DISABLED'),
                      const AlamedButton(label: 'Unavailable', onPressed: null),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // ═══════════════════════════════════════════════════════════
                // 2. SMALL BUTTONS
                // ═══════════════════════════════════════════════════════════
                _header(
                  'Small & Cursory Buttons',
                  sub: 'AlamedSmallButton · AlamedCursoryButton',
                ),
                _card(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _group('SMALL BUTTON — label + icon', [
                        AlamedSmallButton(
                          label: 'Reorder',
                          iconPath:
                              'assets/icons/interactive/ic_reorder.svg',
                          onPressed: () {},
                        ),
                        AlamedSmallButton(
                          label: 'Reorder',
                          iconPath:
                              'assets/icons/interactive/ic_reorder.svg',
                          variant: AlamedSmallButtonVariant.experienceRed,
                          onPressed: () {},
                        ),
                      ]),
                      const SizedBox(height: 16),
                      _group('SMALL BUTTON — icon only', [
                        AlamedSmallButton.iconOnly(
                          iconPath: 'assets/icons/interactive/ic_trash.svg',
                          onPressed: () {},
                        ),
                        AlamedSmallButton.iconOnly(
                          iconPath: 'assets/icons/interactive/ic_add.svg',
                          elevated: true,
                          onPressed: () {},
                        ),
                      ]),
                      const SizedBox(height: 16),
                      _group('CURSORY (filter/tag)', [
                        AlamedCursoryButton(
                          label: 'Hot',
                          variant: AlamedCursoryButtonVariant.grey,
                          onPressed: () {},
                        ),
                        AlamedCursoryButton(
                          label: 'Iced',
                          variant: AlamedCursoryButtonVariant.dark,
                          onPressed: () {},
                        ),
                        const AlamedCursoryButton(
                          label: 'Blended',
                          variant: AlamedCursoryButtonVariant.disabled,
                        ),
                        const AlamedCursoryButton.iconOnly(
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
                _header('AlamedIconButton', sub: 'Circular icon buttons — primary · grey · glass'),
                _card(
                  child: _group('PRIMARY · GREY · GLASS', [
                    AlamedIconButton(
                      iconPath:
                          'assets/icons/interactive/ic_favorite_uncheked.svg',
                      variant: AlamedIconButtonVariant.primary,
                      onPressed: () {},
                    ),
                    AlamedIconButton(
                      iconPath: 'assets/icons/interactive/ic_like.svg',
                      variant: AlamedIconButtonVariant.grey,
                      onPressed: () {},
                    ),
                    AlamedIconButton(
                      iconPath: 'assets/icons/interactive/ic_reorder.svg',
                      variant: AlamedIconButtonVariant.glass,
                      onPressed: () {},
                    ),
                    // Smaller size (32px)
                    AlamedIconButton(
                      iconPath: 'assets/icons/interactive/ic_trash.svg',
                      variant: AlamedIconButtonVariant.grey,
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
                _header('Stepper & Add to Cart', sub: 'AlamedStepper · AlamedAddToCartButton'),
                _card(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _group('SM · MD · LG — value: $_qty', [
                        AlamedStepper(
                          value: _qty,
                          size: AlamedStepperSize.sm,
                          onDecrement: () =>
                              setState(() => _qty = (_qty - 1).clamp(1, 99)),
                          onIncrement: () =>
                              setState(() => _qty = (_qty + 1).clamp(1, 99)),
                        ),
                        AlamedStepper(
                          value: _qty,
                          size: AlamedStepperSize.md,
                          onDecrement: () =>
                              setState(() => _qty = (_qty - 1).clamp(1, 99)),
                          onIncrement: () =>
                              setState(() => _qty = (_qty + 1).clamp(1, 99)),
                        ),
                        AlamedStepper(
                          value: _qty,
                          size: AlamedStepperSize.lg,
                          onDecrement: () =>
                              setState(() => _qty = (_qty - 1).clamp(1, 99)),
                          onIncrement: () =>
                              setState(() => _qty = (_qty + 1).clamp(1, 99)),
                        ),
                      ]),
                      const SizedBox(height: 20),
                      _label('ADD TO CART BUTTON'),
                      AlamedAddToCartButton(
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
                _header('AlamedToggleTab', sub: 'Animated segmented control'),
                _card(
                  child: AlamedToggleTab(
                    tabs: const ['Delivery', 'Pickup', 'Dine-in'],
                    selectedIndex: _toggleTabIndex,
                    onChanged: (i) => setState(() => _toggleTabIndex = i),
                  ),
                ),

                _divider(),

                // ═══════════════════════════════════════════════════════════
                // 6. CONTROLS
                // ═══════════════════════════════════════════════════════════
                _header('Controls', sub: 'AlamedRadio · AlamedCheckbox · AlamedToggle'),
                _card(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _group('RADIO — large / small', [
                        AlamedRadio<String>(
                          value: 'a',
                          groupValue: _radio,
                          size: AlamedRadioSize.large,
                          onChanged: (v) =>
                              setState(() => _radio = v ?? _radio),
                        ),
                        AlamedRadio<String>(
                          value: 'b',
                          groupValue: _radio,
                          size: AlamedRadioSize.small,
                          onChanged: (v) =>
                              setState(() => _radio = v ?? _radio),
                        ),
                        AlamedRadio<String>(
                          value: 'c',
                          groupValue: _radio,
                          size: AlamedRadioSize.large,
                          onChanged: (v) =>
                              setState(() => _radio = v ?? _radio),
                        ),
                      ]),
                      const SizedBox(height: 20),
                      _group('CHECKBOX', [
                        AlamedCheckbox(
                          value: _checkA,
                          onChanged: (v) =>
                              setState(() => _checkA = v ?? false),
                        ),
                        AlamedCheckbox(
                          value: _checkB,
                          onChanged: (v) =>
                              setState(() => _checkB = v ?? false),
                        ),
                      ]),
                      const SizedBox(height: 20),
                      _group('TOGGLE', [
                        AlamedToggle(
                          value: _toggleA,
                          onChanged: (v) => setState(() => _toggleA = v),
                        ),
                        AlamedToggle(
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
                    sub: 'AlamedTextField · AlamedPhoneField'),
                _card(
                  child: Column(
                    children: [
                      AlamedTextField(
                        label: 'First name',
                        hint: 'Add first name',
                        isRequired: true,
                        controller: _nameCtrl,
                      ),
                      const SizedBox(height: 16),
                      AlamedTextField(
                        label: 'Email',
                        hint: 'you@example.com',
                        controller: _errorCtrl,
                        errorText: 'Please enter a valid email address',
                        trailingSvgPath:
                            'assets/icons/interactive/ic_arrow_down.svg',
                      ),
                      const SizedBox(height: 16),
                      const AlamedTextField(
                        label: 'Notes',
                        hint: 'Any special requests…',
                        maxLines: 3,
                        helperText: 'Optional — max 200 characters',
                      ),
                      const SizedBox(height: 16),
                      AlamedPhoneField(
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
                        AlamedBadge(
                          label: 'Selected',
                          variant: AlamedBadgeVariant.filledTint,
                          isSelected: true,
                          onTap: () {},
                        ),
                        AlamedBadge(
                          label: 'Unselected',
                          variant: AlamedBadgeVariant.filledTint,
                          isSelected: false,
                          onTap: () {},
                        ),
                      ]),
                      const SizedBox(height: 14),
                      _group('OUTLINED — selected / unselected', [
                        AlamedBadge(
                          label: 'Selected',
                          variant: AlamedBadgeVariant.outlined,
                          isSelected: true,
                          onTap: () {},
                        ),
                        AlamedBadge(
                          label: 'Unselected',
                          variant: AlamedBadgeVariant.outlined,
                          isSelected: false,
                          onTap: () {},
                        ),
                      ]),
                      const SizedBox(height: 14),
                      _label('MENU TAB BAR — solid md (interactive)'),
                      AlamedBadgeRow(
                        labels: const [
                          'Drinks',
                          'Food',
                          'Ground',
                          'Gallery',
                          'Review',
                        ],
                        selectedIndex: _menuTabIndex,
                        variant: AlamedBadgeVariant.solid,
                        size: AlamedBadgeSize.md,
                        scrollable: true,
                        onChanged: (i) =>
                            setState(() => _menuTabIndex = i),
                      ),
                      const SizedBox(height: 14),
                      _label('FILTER TAB BAR — outlined sm (interactive)'),
                      AlamedBadgeRow(
                        labels: const ['All', 'Hot', 'Iced', 'Blended'],
                        selectedIndex: _filterIndex,
                        variant: AlamedBadgeVariant.outlined,
                        size: AlamedBadgeSize.sm,
                        spacing: 8,
                        onChanged: (i) =>
                            setState(() => _filterIndex = i),
                      ),
                      const SizedBox(height: 14),
                      _group('PRIMARY — action CTAs', [
                        AlamedBadge(
                          label: 'Add filters',
                          variant: AlamedBadgeVariant.primary,
                          leadingIconData: Icons.add,
                          onTap: () {},
                        ),
                        AlamedBadge(
                          label: 'Clear all',
                          variant: AlamedBadgeVariant.primary,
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
                                  (chip) => AlamedBadge(
                                    key: ValueKey(chip),
                                    label: chip,
                                    variant: AlamedBadgeVariant.chip,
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
              child: AlamedBottomNavBar(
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
