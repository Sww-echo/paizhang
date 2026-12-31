import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart'
    show HapticFeedback, LogicalKeyboardKey, TextInputFormatter;

/// Scoreboard design tokens from `docs/design/tokens.json`.
///
/// Keep the light and dark values synchronized with that file; it is the
/// source of truth for the visual system.
class PzColors {
  const PzColors({
    required this.bg,
    required this.surface,
    required this.sunken,
    required this.hair,
    required this.border,
    required this.fg,
    required this.muted,
    required this.subtle,
    required this.brand,
    required this.brandInk,
    required this.hero,
    required this.heroInk,
    required this.heroSub,
    required this.tint,
    required this.tintInk,
    required this.onBrand,
    required this.win,
    required this.winTint,
    required this.winInk,
    required this.lose,
    required this.loseTint,
    required this.loseInk,
    required this.warn,
    required this.warnTint,
    required this.warnInk,
    required this.conflict,
    required this.focus,
    required this.scrim,
  });

  final Color bg;
  final Color surface;
  final Color sunken;
  final Color hair;
  final Color border;
  final Color fg;
  final Color muted;
  final Color subtle;
  final Color brand;
  final Color brandInk;
  final Color hero;
  final Color heroInk;
  final Color heroSub;
  final Color tint;
  final Color tintInk;
  final Color onBrand;
  final Color win;
  final Color winTint;
  final Color winInk;
  final Color lose;
  final Color loseTint;
  final Color loseInk;
  final Color warn;
  final Color warnTint;
  final Color warnInk;
  final Color conflict;
  final Color focus;
  final Color scrim;

  static const light = PzColors(
    bg: Color(0xFFFAFAF6),
    surface: Color(0xFFFFFFFF),
    sunken: Color(0xFFEFF2EE),
    hair: Color(0xFFDDE3DD),
    border: Color(0xFFCBD5CF),
    fg: Color(0xFF132D28),
    muted: Color(0xFF586965),
    subtle: Color(0xFF677671),
    brand: Color(0xFF09583F),
    brandInk: Color(0xFF09583F),
    hero: Color(0xFF09583F),
    heroInk: Color(0xFFFFFFFF),
    heroSub: Color(0xFFC6E0D5),
    tint: Color(0xFFE4F1E9),
    tintInk: Color(0xFF09583F),
    onBrand: Color(0xFFFFFFFF),
    win: Color(0xFFB13C27),
    winTint: Color(0xFFF4DED5),
    winInk: Color(0xFF7E2D1E),
    lose: Color(0xFF235D94),
    loseTint: Color(0xFFDCEAF1),
    loseInk: Color(0xFF24475F),
    warn: Color(0xFF9A6817),
    warnTint: Color(0xFFF5E7C9),
    warnInk: Color(0xFF6F480D),
    conflict: Color(0xFF9A6817),
    focus: Color(0xFF09583F),
    scrim: Color(0x5217342F),
  );

  static const dark = PzColors(
    bg: Color(0xFF151A17),
    surface: Color(0xFF1D2521),
    sunken: Color(0xFF222C27),
    hair: Color(0xFF34403A),
    border: Color(0xFF45534C),
    fg: Color(0xFFF2F0E9),
    muted: Color(0xFFB4B8AF),
    subtle: Color(0xFF919A91),
    brand: Color(0xFF67C1A0),
    brandInk: Color(0xFFB6E1CF),
    hero: Color(0xFF0F241E),
    heroInk: Color(0xFFF2F0E9),
    heroSub: Color(0xFF9FBDB1),
    tint: Color(0xFF233B31),
    tintInk: Color(0xFFC5E9D8),
    onBrand: Color(0xFF0B100E),
    win: Color(0xFFE58E72),
    winTint: Color(0xFF3D241E),
    winInk: Color(0xFFF1B19A),
    lose: Color(0xFF8FB8D5),
    loseTint: Color(0xFF1D2D38),
    loseInk: Color(0xFFB1D1E7),
    warn: Color(0xFFE3B66E),
    warnTint: Color(0xFF3C301A),
    warnInk: Color(0xFFF1D092),
    conflict: Color(0xFFE3B66E),
    focus: Color(0xFFC2A2F1),
    scrim: Color(0x99000000),
  );

  static PzColors of(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark ? dark : light;
}

/// Stable avatar accents are kept in the design layer so presentation widgets
/// do not scatter raw color literals through the UI.
abstract final class PzAvatarColors {
  static const leaf = Color(0xFF2F7D68);
  static const sun = Color(0xFFE29B2D);
  static const wave = Color(0xFF3B82A0);
  static const star = Color(0xFF7B61A8);
  static const fire = Color(0xFFD65A43);
  static const moon = Color(0xFF44546A);
}

abstract final class PzRadius {
  static const double chip = 999;
  static const double xs = 10;
  static const double sm = 14;
  static const double md = 18;
  static const double lg = 24;
  static const double xl = 28;
  static const double control = xs;
  static const double card = 12;
  static const double sheet = 18;

  static BorderRadius get controlAll => BorderRadius.circular(control);
  static BorderRadius get cardAll => BorderRadius.circular(card);
  static BorderRadius get chipAll => BorderRadius.circular(chip);
}

enum PzDepth { flat, raise1, raise2, raise3, sink1, sink2, pressed }

/// Elevation is intentionally quiet in the ledger world. Boundaries and
/// tonal paper surfaces carry hierarchy; this API stays for source
/// compatibility with older presentation widgets.
abstract final class PzShadow {
  // The redesign uses paper boundaries and tonal surfaces instead of
  // neumorphic elevation. Keep the depth API for source compatibility while
  // making every level intentionally flat.
  static const flat = <BoxShadow>[];
  static const darkFlat = <BoxShadow>[];
  static const raise1 = <BoxShadow>[];
  static const raise2 = <BoxShadow>[];
  static const raise3 = <BoxShadow>[];
  static const sink1 = <BoxShadow>[];
  static const sink2 = <BoxShadow>[];
  static const pressed = <BoxShadow>[];
  static const darkRaise1 = <BoxShadow>[];
  static const darkRaise2 = <BoxShadow>[];
  static const darkRaise3 = <BoxShadow>[];
  static const darkSink1 = <BoxShadow>[];
  static const darkSink2 = <BoxShadow>[];
  static const darkPressed = <BoxShadow>[];

  static List<BoxShadow> of(PzDepth depth, Brightness brightness) {
    if (brightness == Brightness.dark) {
      return switch (depth) {
        PzDepth.flat => darkFlat,
        PzDepth.raise1 => darkRaise1,
        PzDepth.raise2 => darkRaise2,
        PzDepth.raise3 => darkRaise3,
        PzDepth.sink1 => darkSink1,
        PzDepth.sink2 => darkSink2,
        PzDepth.pressed => darkPressed,
      };
    }
    return switch (depth) {
      PzDepth.flat => flat,
      PzDepth.raise1 => raise1,
      PzDepth.raise2 => raise2,
      PzDepth.raise3 => raise3,
      PzDepth.sink1 => sink1,
      PzDepth.sink2 => sink2,
      PzDepth.pressed => pressed,
    };
  }
}

/// Explicit signed formatting: sign is the first encoding, never color alone.
/// Zero renders without a sign; negatives use U+2212 like the proposal.
String pzSigned(int value) {
  if (value > 0) return '+$value';
  if (value < 0) return '−${value.abs()}';
  return '0';
}

/// Tabular, monospaced-feeling numerals used for scores and amounts.
TextStyle pzMonoStyle({
  required double size,
  FontWeight weight = FontWeight.w700,
  Color? color,
}) {
  return TextStyle(
    fontFamily: PzTheme.fontFamily,
    fontFamilyFallback: PzTheme.fontFallback,
    fontSize: size,
    fontWeight: weight,
    color: color,
    fontFeatures: const [FontFeature.tabularFigures()],
    letterSpacing: -0.2,
  );
}

/// Shared page transition: a quiet fade with a small upward settle.
class PzPageRoute<T> extends PageRouteBuilder<T> {
  PzPageRoute({required WidgetBuilder builder})
    : super(
        pageBuilder: (context, animation, secondaryAnimation) =>
            builder(context),
        transitionDuration: const Duration(milliseconds: 240),
        reverseTransitionDuration: const Duration(milliseconds: 180),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          if (MediaQuery.maybeOf(context)?.disableAnimations ?? false) {
            return child;
          }
          final curved = CurvedAnimation(
            parent: animation,
            curve: Curves.easeInOutCubic,
          );
          return FadeTransition(
            opacity: curved,
            child: SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0, .025),
                end: Offset.zero,
              ).animate(curved),
              child: child,
            ),
          );
        },
      );
}

/// Staggered entrance used for first-screen cards and rows.
class PzReveal extends StatefulWidget {
  const PzReveal({required this.child, this.delay = Duration.zero, super.key});

  final Widget child;
  final Duration delay;

  @override
  State<PzReveal> createState() => _PzRevealState();
}

class _PzRevealState extends State<PzReveal>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 240),
  );
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    if (widget.delay == Duration.zero) {
      _controller.forward();
    } else {
      _timer = Timer(widget.delay, () {
        if (mounted) _controller.forward();
      });
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.maybeOf(context)?.disableAnimations ?? false) {
      return widget.child;
    }
    final animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic,
    );
    return AnimatedBuilder(
      animation: animation,
      child: widget.child,
      builder: (context, child) {
        return Opacity(
          opacity: animation.value,
          child: Transform.translate(
            offset: Offset(0, 12 * (1 - animation.value)),
            child: child,
          ),
        );
      },
    );
  }
}

/// Positive/negative score text with explicit sign and unit.
class PzScoreText extends StatelessWidget {
  const PzScoreText(
    this.value, {
    super.key,
    this.unit,
    this.size = 21,
    this.color,
    this.alignment = TextAlign.right,
  });

  final int value;
  final String? unit;
  final double size;
  final Color? color;
  final TextAlign alignment;

  @override
  Widget build(BuildContext context) {
    final c = PzColors.of(context);
    final tone =
        color ??
        (value > 0
            ? c.win
            : value < 0
            ? c.lose
            : c.muted);
    final visible = unit == null || unit!.isEmpty
        ? pzSigned(value)
        : '${pzSigned(value)} $unit';
    final spoken = value > 0
        ? '收入 ${value.abs()} ${unit ?? ''}'
        : value < 0
        ? '支出 ${value.abs()} ${unit ?? ''}'
        : '持平 0 ${unit ?? ''}';
    return Semantics(
      label: spoken.trim(),
      excludeSemantics: true,
      child: Text(
        visible,
        textAlign: alignment,
        style: pzMonoStyle(size: size, color: tone),
      ),
    );
  }
}

enum PzButtonTone { primary, secondary, ghost }

/// 48 px minimum touch target; the primary action is 52 px tall.
class PzButton extends StatelessWidget {
  const PzButton({
    super.key,
    required this.label,
    this.onPressed,
    this.icon,
    this.tone = PzButtonTone.primary,
    this.busy = false,
    this.busyLabel,
    this.minHeight = 52,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final PzButtonTone tone;
  final bool busy;
  final String? busyLabel;
  final double minHeight;

  @override
  Widget build(BuildContext context) {
    final c = PzColors.of(context);
    final primary = tone == PzButtonTone.primary;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final foreground = primary ? (dark ? c.onBrand : c.heroInk) : c.brandInk;
    final background = switch (tone) {
      PzButtonTone.primary => dark ? c.brand : c.hero,
      PzButtonTone.secondary => c.surface,
      PzButtonTone.ghost => Colors.transparent,
    };
    final text = busy ? (busyLabel ?? '正在提交…') : label;
    return FilledButton(
      onPressed: busy || onPressed == null
          ? null
          : () {
              unawaited(HapticFeedback.lightImpact());
              onPressed!();
            },
      style:
          FilledButton.styleFrom(
            backgroundColor: background,
            foregroundColor: foreground,
            disabledBackgroundColor: c.sunken,
            disabledForegroundColor: c.muted,
            minimumSize: Size(48, minHeight),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            elevation: 0,
            shape: RoundedRectangleBorder(borderRadius: PzRadius.controlAll),
            textStyle: const TextStyle(
              fontFamily: PzTheme.fontFamily,
              fontFamilyFallback: PzTheme.fontFallback,
              fontSize: 15,
              fontWeight: FontWeight.w700,
            ),
          ).copyWith(
            side: WidgetStateProperty.resolveWith((states) {
              if (states.contains(WidgetState.focused)) {
                return BorderSide(color: c.focus, width: 2);
              }
              if (tone == PzButtonTone.secondary) {
                return BorderSide(color: c.border);
              }
              return BorderSide.none;
            }),
          ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (busy) ...[
            Icon(Icons.hourglass_top_rounded, size: 18, color: c.muted),
            const SizedBox(width: 8),
          ] else if (icon != null) ...[
            Icon(icon, size: 20),
            const SizedBox(width: 6),
          ],
          Flexible(child: Text(text, textAlign: TextAlign.center)),
        ],
      ),
    );
  }
}

/// Quick-select chip (常用金额、平摊、正负切换).
class PzChip extends StatefulWidget {
  const PzChip({
    super.key,
    required this.label,
    this.onTap,
    this.hot = false,
    this.enabled = true,
  });

  final String label;
  final VoidCallback? onTap;
  final bool hot;
  final bool enabled;

  @override
  State<PzChip> createState() => _PzChipState();
}

class _PzChipState extends State<PzChip> {
  bool _down = false;
  bool _focused = false;

  @override
  Widget build(BuildContext context) {
    final c = PzColors.of(context);
    final background = widget.hot || _down ? c.tint : c.surface;
    final foreground = widget.hot ? c.brandInk : c.fg;
    final enabled = widget.enabled && widget.onTap != null;
    final reduceMotion =
        MediaQuery.maybeOf(context)?.disableAnimations ?? false;
    void activate() {
      if (!enabled) return;
      setState(() => _down = false);
      widget.onTap?.call();
      unawaited(HapticFeedback.lightImpact());
    }

    return Semantics(
      button: true,
      enabled: enabled,
      label: widget.label,
      child: FocusableActionDetector(
        enabled: enabled,
        onShowFocusHighlight: (focused) {
          if (mounted) setState(() => _focused = focused);
        },
        shortcuts: <ShortcutActivator, Intent>{
          SingleActivator(LogicalKeyboardKey.enter): ActivateIntent(),
          SingleActivator(LogicalKeyboardKey.space): ActivateIntent(),
        },
        actions: <Type, Action<Intent>>{
          ActivateIntent: CallbackAction<ActivateIntent>(
            onInvoke: (_) {
              activate();
              return null;
            },
          ),
        },
        child: GestureDetector(
          onTapDown: enabled ? (_) => setState(() => _down = true) : null,
          onTap: enabled ? activate : null,
          onTapCancel: enabled ? () => setState(() => _down = false) : null,
          child: AnimatedContainer(
            duration: reduceMotion
                ? const Duration(milliseconds: 120)
                : const Duration(milliseconds: 180),
            curve: Curves.easeOutCubic,
            constraints: const BoxConstraints(minHeight: 44, minWidth: 64),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              color: enabled ? background : c.sunken,
              borderRadius: PzRadius.chipAll,
              border: Border.all(
                color: _focused
                    ? c.focus
                    : enabled && widget.hot
                    ? c.brand
                    : c.border,
                width: _focused ? 2 : 1,
              ),
              boxShadow: PzShadow.of(
                enabled && (_down || widget.hot)
                    ? (_down ? PzDepth.pressed : PzDepth.raise1)
                    : PzDepth.flat,
                Theme.of(context).brightness,
              ),
            ),
            child: Text(
              widget.label,
              textAlign: TextAlign.center,
              style: pzMonoStyle(
                size: 13,
                weight: FontWeight.w600,
                color: enabled ? foreground : c.subtle,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Rounded status pill used in board headers.
class PzPill extends StatelessWidget {
  const PzPill(this.label, {super.key, this.tone = PzPillTone.brand});

  final String label;
  final PzPillTone tone;

  @override
  Widget build(BuildContext context) {
    final c = PzColors.of(context);
    final (background, foreground) = switch (tone) {
      PzPillTone.brand => (c.tint, c.brandInk),
      PzPillTone.accent => (c.warnTint, c.warnInk),
      PzPillTone.grey => (c.sunken, c.muted),
      PzPillTone.win => (c.winTint, c.winInk),
      PzPillTone.current => (c.tint, c.tintInk),
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: background,
        borderRadius: PzRadius.chipAll,
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 11.5,
          fontWeight: FontWeight.w700,
          color: foreground,
        ),
      ),
    );
  }
}

enum PzPillTone { brand, accent, grey, win, current }

/// Surface board: the single grouping primitive for lists of rows.
class PzBoard extends StatelessWidget {
  const PzBoard({
    super.key,
    this.title,
    this.pill,
    this.headerTrailing,
    this.children = const [],
    this.dividerBetween = true,
    this.background,
    this.onHeaderTap,
  });

  final String? title;
  final Widget? pill;
  final Widget? headerTrailing;
  final List<Widget> children;
  final bool dividerBetween;

  /// Defaults to the surface token; dialogs use the sunken token.
  final Color? background;

  /// Makes the header row tappable (展开／收起 etc.).
  final VoidCallback? onHeaderTap;

  @override
  Widget build(BuildContext context) {
    final c = PzColors.of(context);
    final rows = <Widget>[];
    for (var index = 0; index < children.length; index++) {
      rows.add(children[index]);
      if (dividerBetween && index != children.length - 1) {
        rows.add(Divider(height: 1, thickness: 1, color: c.hair));
      }
    }
    return Container(
      decoration: BoxDecoration(
        color: background ?? c.surface,
        borderRadius: PzRadius.cardAll,
        border: Border.all(color: c.border),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (title != null)
            _PzBoardHeader(
              title: title!,
              pill: pill,
              trailing: headerTrailing,
              onTap: onHeaderTap,
            ),
          ...rows,
        ],
      ),
    );
  }
}

class _PzBoardHeader extends StatelessWidget {
  const _PzBoardHeader({
    required this.title,
    required this.pill,
    required this.trailing,
    required this.onTap,
  });

  final String title;
  final Widget? pill;
  final Widget? trailing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final c = PzColors.of(context);
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Container(
          constraints: const BoxConstraints(minHeight: 48),
          padding: EdgeInsets.symmetric(
            horizontal: 16,
            vertical: trailing == null ? 12 : 4,
          ),
          decoration: BoxDecoration(
            border: Border(bottom: BorderSide(color: c.hair)),
          ),
          child: Row(
            children: [
              Expanded(
                child: Semantics(
                  header: true,
                  child: Text(
                    title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: c.fg,
                    ),
                  ),
                ),
              ),
              if (trailing != null) ...[
                const SizedBox(width: 8),
                Flexible(
                  fit: FlexFit.loose,
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: trailing!,
                  ),
                ),
              ],
              if (pill != null) ...[
                const SizedBox(width: 8),
                Flexible(
                  child: Align(alignment: Alignment.centerRight, child: pill!),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Board row: rank / avatar / name / detail / trailing value.
class PzBoardRow extends StatelessWidget {
  const PzBoardRow({
    super.key,
    this.rank,
    this.avatar,
    required this.title,
    this.detail,
    this.trailing,
    this.onTap,
    this.highlight = false,
    this.titleColor,
  });

  final String? rank;
  final Widget? avatar;
  final String title;
  final String? detail;
  final Widget? trailing;
  final VoidCallback? onTap;
  final bool highlight;
  final Color? titleColor;

  @override
  Widget build(BuildContext context) {
    final c = PzColors.of(context);
    return Material(
      color: highlight ? c.tint : Colors.transparent,
      child: InkWell(
        onTap: onTap == null
            ? null
            : () {
                unawaited(HapticFeedback.selectionClick());
                onTap!();
              },
        focusColor: c.focus.withValues(alpha: .14),
        child: Container(
          constraints: const BoxConstraints(minHeight: 60),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final large = MediaQuery.textScalerOf(context).scale(15) > 21;
              final info = Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 15,
                      height: 1.35,
                      fontWeight: FontWeight.w700,
                      color: titleColor ?? c.fg,
                    ),
                  ),
                  if (detail != null && detail!.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Text(
                      detail!,
                      style: TextStyle(
                        fontSize: 13,
                        height: 1.4,
                        color: c.muted,
                      ),
                    ),
                  ],
                ],
              );
              return Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Row(
                    children: [
                      if (rank != null) ...[
                        SizedBox(
                          width: 22,
                          child: Text(
                            rank!,
                            textAlign: TextAlign.center,
                            style: pzMonoStyle(size: 13, color: c.muted),
                          ),
                        ),
                        const SizedBox(width: 8),
                      ],
                      if (avatar != null) ...[
                        avatar!,
                        const SizedBox(width: 12),
                      ],
                      Expanded(child: info),
                      if (trailing != null && !large) ...[
                        const SizedBox(width: 8),
                        ConstrainedBox(
                          constraints: BoxConstraints(
                            maxWidth: constraints.maxWidth * .46,
                          ),
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            child: trailing!,
                          ),
                        ),
                      ],
                    ],
                  ),
                  if (trailing != null && large) ...[
                    const SizedBox(height: 6),
                    FittedBox(fit: BoxFit.scaleDown, child: trailing!),
                  ],
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

/// Sunken summary meter (合计转出、本回合差额).
class PzMeter extends StatelessWidget {
  const PzMeter({
    super.key,
    required this.label,
    required this.value,
    this.tone = PzMeterTone.neutral,
  });

  final String label;
  final String value;
  final PzMeterTone tone;

  @override
  Widget build(BuildContext context) {
    final c = PzColors.of(context);
    final valueColor = switch (tone) {
      PzMeterTone.neutral => c.fg,
      PzMeterTone.balanced => c.brandInk,
      PzMeterTone.unbalanced => c.warn,
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 11),
      decoration: BoxDecoration(
        color: c.sunken,
        borderRadius: PzRadius.controlAll,
        border: Border.all(color: c.border),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: TextStyle(fontSize: 12.5, color: c.muted),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: pzMonoStyle(size: 14, color: valueColor),
            ),
          ),
        ],
      ),
    );
  }
}

enum PzMeterTone { neutral, balanced, unbalanced }

/// Inline warning box for pending/conflict/closed states.
class PzNotice extends StatelessWidget {
  const PzNotice({super.key, required this.message, this.title, this.trailing});

  final String message;
  final String? title;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final c = PzColors.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: c.warnTint,
        borderRadius: PzRadius.controlAll,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                if (title != null) ...[
                  Text(
                    title!,
                    style: TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w700,
                      color: c.warnInk,
                    ),
                  ),
                  const SizedBox(height: 2),
                ],
                Text(message, style: TextStyle(fontSize: 13, color: c.warnInk)),
              ],
            ),
          ),
          ?trailing,
        ],
      ),
    );
  }
}

/// Sunken context block: "周五夜局 · 晚场麻将" + secondary line.
class PzContextBox extends StatelessWidget {
  const PzContextBox({
    super.key,
    required this.title,
    this.subtitle,
    this.child,
  });

  final String title;
  final String? subtitle;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final c = PzColors.of(context);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: c.sunken,
        borderRadius: PzRadius.controlAll,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: c.fg,
            ),
          ),
          if (subtitle != null) ...[
            const SizedBox(height: 3),
            Text(subtitle!, style: TextStyle(fontSize: 12, color: c.muted)),
          ],
          if (child != null) ...[const SizedBox(height: 10), child!],
        ],
      ),
    );
  }
}

/// Field label, always visible above its input.
class PzLabel extends StatelessWidget {
  const PzLabel(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    final c = PzColors.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w700,
          color: c.fg,
        ),
      ),
    );
  }
}

/// Sunken text field with a single, accessible focus ring.
class PzTextField extends StatefulWidget {
  const PzTextField({
    super.key,
    this.controller,
    this.focusNode,
    this.enabled = true,
    this.readOnly = false,
    this.autofocus = false,
    this.hint,
    this.keyboardType,
    this.inputFormatters,
    this.onChanged,
    this.onSubmitted,
    this.textInputAction,
    this.maxLines = 1,
    this.maxLength,
    this.suffix,
    this.semanticsLabel,
    this.autoFill = false,
    this.textAlign = TextAlign.start,
    this.fieldKey,
  });

  final TextEditingController? controller;
  final FocusNode? focusNode;
  final bool enabled;
  final bool readOnly;
  final bool autofocus;
  final String? hint;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final TextInputAction? textInputAction;
  final int? maxLines;
  final int? maxLength;
  final Widget? suffix;
  final String? semanticsLabel;

  /// Tinted fill for 自动补齐 / 平摊填入 values.
  final bool autoFill;
  final TextAlign textAlign;

  /// Key placed on the inner [TextField] (form-field level, not the wrapper).
  final Key? fieldKey;

  @override
  State<PzTextField> createState() => _PzTextFieldState();
}

class _PzTextFieldState extends State<PzTextField> {
  late FocusNode _focusNode;
  bool _ownsFocusNode = false;

  @override
  void initState() {
    super.initState();
    _setFocusNode(widget.focusNode);
  }

  void _setFocusNode(FocusNode? focusNode) {
    _focusNode = focusNode ?? FocusNode();
    _ownsFocusNode = focusNode == null;
  }

  @override
  void didUpdateWidget(covariant PzTextField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.focusNode == widget.focusNode) return;
    if (_ownsFocusNode) _focusNode.dispose();
    _setFocusNode(widget.focusNode);
  }

  @override
  void dispose() {
    if (_ownsFocusNode) _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = PzColors.of(context);
    final reduceMotion =
        MediaQuery.maybeOf(context)?.disableAnimations ?? false;
    final field = TextField(
      key: widget.fieldKey,
      controller: widget.controller,
      focusNode: _focusNode,
      enabled: widget.enabled,
      readOnly: widget.readOnly,
      autofocus: widget.autofocus,
      keyboardType: widget.keyboardType,
      inputFormatters: widget.inputFormatters,
      onChanged: widget.onChanged,
      onSubmitted: widget.onSubmitted,
      textInputAction: widget.textInputAction,
      maxLines: widget.maxLines,
      maxLength: widget.maxLength,
      style: TextStyle(
        fontSize: widget.textAlign == TextAlign.right ? 17 : 15,
        color: c.fg,
        fontWeight: widget.textAlign == TextAlign.right
            ? FontWeight.w600
            : FontWeight.normal,
        fontFeatures: const [FontFeature.tabularFigures()],
      ),
      textAlign: widget.textAlign,
      decoration: InputDecoration(
        isDense: true,
        filled: false,
        hintText: widget.hint,
        hintStyle: TextStyle(fontSize: 14, color: c.muted),
        suffixIcon: widget.suffix,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
        constraints: const BoxConstraints(minHeight: 56),
        border: InputBorder.none,
        enabledBorder: InputBorder.none,
        disabledBorder: InputBorder.none,
        focusedBorder: InputBorder.none,
      ),
    );
    Widget result(bool focused) => AnimatedContainer(
      duration: reduceMotion
          ? const Duration(milliseconds: 120)
          : const Duration(milliseconds: 180),
      curve: Curves.easeOutCubic,
      decoration: BoxDecoration(
        color: !widget.enabled
            ? c.sunken
            : widget.autoFill
            ? c.tint
            : c.sunken,
        borderRadius: BorderRadius.circular(PzRadius.sm),
        border: Border.all(
          color: focused ? c.focus : c.border,
          width: focused ? 2 : 1,
        ),
      ),
      child: field,
    );
    final wrapped = AnimatedBuilder(
      animation: _focusNode,
      builder: (_, _) => result(_focusNode.hasFocus),
    );
    if (widget.semanticsLabel == null) return wrapped;
    return Semantics(
      label: widget.semanticsLabel,
      textField: true,
      child: wrapped,
    );
  }
}

/// Token-styled dropdown (牌局选择 etc.).
class PzDropdown<T> extends StatelessWidget {
  const PzDropdown({
    super.key,
    required this.value,
    required this.items,
    required this.onChanged,
    this.label,
    this.enabled = true,
  });

  final T? value;
  final List<DropdownMenuItem<T>> items;
  final ValueChanged<T?>? onChanged;
  final String? label;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final c = PzColors.of(context);
    return DropdownButtonFormField<T>(
      initialValue: value,
      items: items,
      onChanged: enabled ? onChanged : null,
      isExpanded: true,
      icon: Icon(Icons.expand_more_rounded, color: c.muted),
      dropdownColor: c.surface,
      style: TextStyle(fontSize: 15, color: c.fg),
      decoration: InputDecoration(
        isDense: true,
        filled: true,
        fillColor: c.sunken,
        labelText: label,
        labelStyle: TextStyle(fontSize: 13, color: c.muted),
        floatingLabelStyle: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w700,
          color: c.brandInk,
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
        constraints: const BoxConstraints(minHeight: 56),
        border: OutlineInputBorder(
          borderRadius: PzRadius.controlAll,
          borderSide: BorderSide(color: c.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: PzRadius.controlAll,
          borderSide: BorderSide(color: c.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: PzRadius.controlAll,
          borderSide: BorderSide(color: c.focus, width: 2),
        ),
      ),
    );
  }
}

class PzHint extends StatelessWidget {
  const PzHint(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    final c = PzColors.of(context);
    return Text(
      text,
      style: TextStyle(fontSize: 12, height: 1.6, color: c.muted),
    );
  }
}

class PzFormError extends StatelessWidget {
  const PzFormError(this.message, {super.key});

  final String? message;

  @override
  Widget build(BuildContext context) {
    if (message == null || message!.isEmpty) return const SizedBox.shrink();
    final c = PzColors.of(context);
    return Semantics(
      liveRegion: true,
      child: Text(
        message!,
        style: TextStyle(fontSize: 13, height: 1.5, color: c.conflict),
      ),
    );
  }
}

/// Checkbox line with a 48 px touch target.
class PzCheckline extends StatelessWidget {
  const PzCheckline({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
  });

  final String label;
  final bool value;
  final ValueChanged<bool>? onChanged;

  @override
  Widget build(BuildContext context) {
    final c = PzColors.of(context);
    return InkWell(
      onTap: onChanged == null ? null : () => onChanged!(!value),
      borderRadius: PzRadius.controlAll,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 48),
        child: Row(
          children: [
            Checkbox(
              value: value,
              onChanged: onChanged == null
                  ? null
                  : (next) => onChanged!(next ?? false),
              activeColor: c.brand,
              checkColor: c.onBrand,
              visualDensity: VisualDensity.compact,
            ),
            const SizedBox(width: 4),
            Expanded(
              child: Text(label, style: TextStyle(fontSize: 13, color: c.fg)),
            ),
          ],
        ),
      ),
    );
  }
}

/// Section heading inside pages.
class PzSectionTitle extends StatelessWidget {
  const PzSectionTitle(this.title, {super.key, this.action});

  final String title;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final c = PzColors.of(context);
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: c.fg,
            ),
          ),
        ),
        ?action,
      ],
    );
  }
}

/// A restrained page title used across top-level surfaces. The title owns the
/// hierarchy; supporting copy stays secondary and actions align to the same
/// baseline instead of becoming another card.
class PzPageHeader extends StatelessWidget {
  const PzPageHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.action,
    this.compact = false,
  });

  final String title;
  final String? subtitle;
  final Widget? action;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final c = PzColors.of(context);
    return Padding(
      padding: EdgeInsets.only(bottom: compact ? 14 : 22),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: compact ? 20 : 28,
                    height: 1.12,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.5,
                    color: c.fg,
                  ),
                ),
                if (subtitle != null) ...[
                  const SizedBox(height: 7),
                  Text(
                    subtitle!,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 13,
                      height: 1.45,
                      color: c.muted,
                    ),
                  ),
                ],
              ],
            ),
          ),
          if (action != null) ...[const SizedBox(width: 12), action!],
        ],
      ),
    );
  }
}

/// 牌桌、记分和结算共用的深墨封面。窄屏大字号优先留出文字空间。
class PzLedgerCover extends StatelessWidget {
  const PzLedgerCover({required this.child, this.onTap, super.key});

  final Widget child;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final c = PzColors.of(context);
    return Material(
      color: c.hero,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: PzRadius.cardAll,
        side: BorderSide(color: c.heroSub.withValues(alpha: .22)),
      ),
      child: InkWell(
        onTap: onTap,
        focusColor: c.heroSub.withValues(alpha: .24),
        hoverColor: c.heroSub.withValues(alpha: .10),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final showCards =
                constraints.maxWidth >= 300 &&
                MediaQuery.textScalerOf(context).scale(16) < 22;
            final width = constraints.maxWidth >= 450 ? 108.0 : 84.0;
            return Stack(
              alignment: Alignment.centerRight,
              children: [
                if (showCards)
                  Positioned(
                    right: 16,
                    child: CustomPaint(
                      size: Size.square(width),
                      painter: const _PlayingCardsPainter(),
                    ),
                  ),
                Padding(
                  padding: EdgeInsets.fromLTRB(
                    20,
                    20,
                    showCards ? width + 24 : 20,
                    20,
                  ),
                  child: SizedBox(
                    width: double.infinity,
                    child: DefaultTextStyle(
                      style: TextStyle(
                        fontFamily: PzTheme.fontFamily,
                        fontFamilyFallback: PzTheme.fontFallback,
                        color: c.heroInk,
                        fontSize: 14,
                        height: 1.4,
                      ),
                      child: child,
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _PlayingCardsPainter extends CustomPainter {
  const _PlayingCardsPainter();

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 100);
    final paper = PzColors.light.surface;
    final ink = PzColors.light.hero;
    final paint = Paint()..isAntiAlias = true;
    final card = RRect.fromRectAndRadius(
      const Rect.fromLTWH(-24, -35, 48, 70),
      const Radius.circular(5),
    );
    canvas.save();
    canvas.translate(34, 43);
    canvas.rotate(-.26);
    canvas.drawRRect(card, paint..color = PzColors.light.heroSub);
    canvas.drawRRect(
      card.deflate(4),
      paint
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1
        ..color = ink,
    );
    for (final y in [-24.0, 18.0]) {
      canvas.drawPath(
        Path()
          ..moveTo(-15, y)
          ..lineTo(-12, y + 4)
          ..lineTo(-15, y + 8)
          ..lineTo(-18, y + 4)
          ..close(),
        paint..style = PaintingStyle.fill,
      );
    }
    canvas.restore();
    canvas.translate(63, 56);
    canvas.rotate(.28);
    canvas.drawRRect(card.inflate(2), paint..color = ink);
    canvas.drawRRect(card, paint..color = paper);
    final diamond = Path()
      ..moveTo(0, -14)
      ..lineTo(10, 0)
      ..lineTo(0, 14)
      ..lineTo(-10, 0)
      ..close();
    canvas.drawPath(diamond, paint..color = PzColors.light.win);
    for (final sign in [-1.0, 1.0]) {
      canvas.save();
      canvas.translate(sign * 16, sign * 26);
      canvas.scale(.32);
      canvas.drawPath(diamond, paint);
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(_PlayingCardsPainter oldDelegate) => false;
}

/// Keeps the same content measure across list, room and account screens.
class PzLedgerBackground extends StatelessWidget {
  const PzLedgerBackground({
    required this.child,
    this.maxWidth = 800,
    super.key,
  });

  final double maxWidth;

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final c = PzColors.of(context);
    return ColoredBox(
      color: c.bg,
      child: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxWidth),
          child: SizedBox.expand(child: child),
        ),
      ),
    );
  }
}

/// Constrains content to a comfortable reading and operating width.
class PzPageFrame extends StatelessWidget {
  const PzPageFrame({required this.child, super.key, this.maxWidth = 920});

  final Widget child;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
          child: child,
        ),
      ),
    );
  }
}

/// Common shell for secondary pages so app bars and paper surfaces stay
/// consistent even when the page is reached from a deep link or history row.
class PzPageScaffold extends StatelessWidget {
  const PzPageScaffold({
    super.key,
    required this.title,
    required this.body,
    this.subtitle,
    this.actions,
    this.maxWidth = 920,
  });

  final String title;
  final String? subtitle;
  final Widget body;
  final List<Widget>? actions;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title, maxLines: 1, overflow: TextOverflow.ellipsis),
        actions: actions,
      ),
      body: PzLedgerBackground(
        child: PzPageFrame(
          maxWidth: maxWidth,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (subtitle != null)
                PzPageHeader(title: title, subtitle: subtitle, compact: true),
              Expanded(child: body),
            ],
          ),
        ),
      ),
    );
  }
}

/// 常规高度固定操作区；横屏或软键盘挤压时让整个表单可滚动。
class PzDialogShell extends StatelessWidget {
  const PzDialogShell({
    super.key,
    required this.title,
    this.subtitle,
    this.children = const [],
    this.actions = const [],
    this.footer,
    this.fullScreenOnPhone = false,
    this.maxWidth = 440,
  });

  final String title;
  final String? subtitle;
  final List<Widget> children;

  final Widget? footer;
  final bool fullScreenOnPhone;
  final List<Widget> actions;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    final c = PzColors.of(context);
    final full = fullScreenOnPhone && MediaQuery.sizeOf(context).width < 600;
    return Dialog(
      insetPadding: full
          ? EdgeInsets.zero
          : const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
      backgroundColor: full ? c.bg : c.surface,
      elevation: 0,
      shape: full
          ? const RoundedRectangleBorder()
          : RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(PzRadius.sheet),
              side: BorderSide(color: c.border),
            ),
      child: ConstrainedBox(
        constraints: full
            ? const BoxConstraints.expand()
            : BoxConstraints(
                maxWidth: maxWidth,
                maxHeight: MediaQuery.sizeOf(context).height * .94,
              ),
        child: Padding(
          padding: EdgeInsets.all(full ? 20 : 16),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final large = MediaQuery.textScalerOf(context).scale(15) > 20;
              final scrollAll =
                  constraints.maxHeight < 360 || large || actions.length > 2;
              final header = Semantics(
                header: true,
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: full ? 26 : 20,
                    fontWeight: FontWeight.w700,
                    color: c.fg,
                  ),
                ),
              );
              final content = <Widget>[
                if (subtitle != null) PzHint(subtitle!),
                ...children,
              ];
              final bottom = <Widget>[
                if (footer != null) ...[const SizedBox(height: 12), footer!],
                if (actions.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  if (large || actions.length > 2)
                    for (final action in actions)
                      Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: action,
                      )
                  else
                    Row(
                      children: [
                        for (var i = 0; i < actions.length; i++) ...[
                          if (i != 0) const SizedBox(width: 8),
                          Expanded(
                            flex: i == actions.length - 1 ? 6 : 5,
                            child: actions[i],
                          ),
                        ],
                      ],
                    ),
                ],
              ];
              final scroll = SingleChildScrollView(
                key: ValueKey(title),
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (scrollAll) header,
                    for (final item in content) ...[
                      const SizedBox(height: 12),
                      item,
                    ],
                    if (scrollAll) ...bottom,
                  ],
                ),
              );
              if (scrollAll) return scroll;
              return Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  header,
                  Flexible(
                    fit: full ? FlexFit.tight : FlexFit.loose,
                    child: scroll,
                  ),
                  ...bottom,
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

/// Shared theme built from the same tokens.
abstract final class PzTheme {
  static const fontFamily = 'Nunito Sans';
  static const fontFallback = [
    'ChillRoundF',
    'PingFang SC',
    'Noto Sans CJK SC',
    'Microsoft YaHei',
    'sans-serif',
  ];
  static const totalSize = 32.0;

  static ThemeData light() => _build(PzColors.light, Brightness.light);

  static ThemeData dark() => _build(PzColors.dark, Brightness.dark);

  static ThemeData _build(PzColors c, Brightness brightness) {
    final scheme =
        ColorScheme.fromSeed(
          seedColor: c.brand,
          brightness: brightness,
        ).copyWith(
          primary: c.brand,
          onPrimary: c.onBrand,
          primaryContainer: c.tint,
          onPrimaryContainer: c.tintInk,
          primaryFixed: c.brand,
          primaryFixedDim: c.brand,
          onPrimaryFixed: c.onBrand,
          onPrimaryFixedVariant: c.onBrand,
          secondary: c.brand,
          onSecondary: c.onBrand,
          secondaryContainer: c.tint,
          onSecondaryContainer: c.tintInk,
          secondaryFixed: c.brand,
          secondaryFixedDim: c.brand,
          onSecondaryFixed: c.onBrand,
          onSecondaryFixedVariant: c.onBrand,
          tertiary: c.warn,
          onTertiary: c.onBrand,
          tertiaryContainer: c.warnTint,
          onTertiaryContainer: c.warnInk,
          tertiaryFixed: c.warn,
          tertiaryFixedDim: c.warn,
          onTertiaryFixed: c.onBrand,
          onTertiaryFixedVariant: c.onBrand,
          surface: c.bg,
          onSurface: c.fg,
          error: c.win,
          onError: c.onBrand,
          errorContainer: c.winTint,
          onErrorContainer: c.winInk,
          surfaceDim: c.bg,
          surfaceBright: c.surface,
          surfaceContainerLowest: c.sunken,
          surfaceContainer: c.surface,
          surfaceContainerHigh: c.surface,
          outline: c.border,
          outlineVariant: c.hair,
          shadow: c.sunken,
          scrim: c.scrim,
          inverseSurface: c.hero,
          onInverseSurface: c.heroInk,
          inversePrimary: c.brandInk,
          surfaceTint: Colors.transparent,
          surfaceContainerHighest: c.sunken,
          surfaceContainerLow: c.surface,
          onSurfaceVariant: c.muted,
        );
    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      splashFactory: NoSplash.splashFactory,
      scaffoldBackgroundColor: c.bg,
      fontFamily: fontFamily,
      fontFamilyFallback: fontFallback,
      appBarTheme: AppBarTheme(
        backgroundColor: c.bg,
        foregroundColor: c.fg,
        elevation: 0,
        centerTitle: false,
        surfaceTintColor: Colors.transparent,
        scrolledUnderElevation: 0,
        titleTextStyle: TextStyle(
          fontFamily: PzTheme.fontFamily,
          fontFamilyFallback: PzTheme.fontFallback,
          color: c.fg,
          fontSize: 18,
          fontWeight: FontWeight.w800,
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: c.surface,
        indicatorColor: c.tint,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        height: 68,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        iconTheme: WidgetStateProperty.resolveWith(
          (states) => IconThemeData(
            color: states.contains(WidgetState.selected) ? c.brandInk : c.muted,
          ),
        ),
        labelTextStyle: WidgetStateProperty.resolveWith(
          (states) => TextStyle(
            fontFamily: fontFamily,
            fontFamilyFallback: fontFallback,
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: states.contains(WidgetState.selected) ? c.brandInk : c.muted,
          ),
        ),
      ),
      navigationRailTheme: NavigationRailThemeData(
        backgroundColor: c.surface,
        indicatorColor: c.tint,
        selectedIconTheme: IconThemeData(color: c.brandInk),
        unselectedIconTheme: IconThemeData(color: c.muted),
        selectedLabelTextStyle: TextStyle(
          fontFamily: PzTheme.fontFamily,
          fontFamilyFallback: PzTheme.fontFallback,
          color: c.brandInk,
          fontSize: 12,
          fontWeight: FontWeight.w700,
        ),
        unselectedLabelTextStyle: TextStyle(
          fontFamily: PzTheme.fontFamily,
          fontFamilyFallback: PzTheme.fontFallback,
          color: c.muted,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
      dividerTheme: DividerThemeData(color: c.hair, thickness: 1, space: 1),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: c.sunken,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(PzRadius.sm),
          borderSide: BorderSide(color: c.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(PzRadius.sm),
          borderSide: BorderSide(color: c.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(PzRadius.sm),
          borderSide: BorderSide(color: c.focus, width: 2),
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(PzRadius.sm),
          borderSide: BorderSide.none,
        ),
        hintStyle: TextStyle(color: c.muted),
        labelStyle: TextStyle(color: c.muted),
        floatingLabelStyle: TextStyle(
          color: c.brandInk,
          fontWeight: FontWeight.w700,
        ),
      ),
      cardTheme: CardThemeData(
        color: c.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: PzRadius.cardAll,
          side: BorderSide(color: c.border),
        ),
      ),
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: <TargetPlatform, PageTransitionsBuilder>{
          TargetPlatform.android: FadeUpwardsPageTransitionsBuilder(),
          TargetPlatform.iOS: FadeUpwardsPageTransitionsBuilder(),
          TargetPlatform.macOS: FadeUpwardsPageTransitionsBuilder(),
          TargetPlatform.linux: FadeUpwardsPageTransitionsBuilder(),
          TargetPlatform.windows: FadeUpwardsPageTransitionsBuilder(),
          TargetPlatform.fuchsia: FadeUpwardsPageTransitionsBuilder(),
        },
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: c.hero,
        contentTextStyle: TextStyle(
          fontFamily: fontFamily,
          fontFamilyFallback: fontFallback,
          color: c.heroInk,
          fontSize: 14,
        ),
        behavior: SnackBarBehavior.floating,
      ),
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: c.brand,
        selectionColor: c.tint,
      ),
    );
  }
}

/// All dialogs share the warm-paper scrim token.
Future<T?> showPzDialog<T>({
  required BuildContext context,
  required WidgetBuilder builder,
  bool barrierDismissible = true,
}) {
  return showDialog<T>(
    context: context,
    barrierDismissible: barrierDismissible,
    barrierColor: PzColors.of(context).scrim,
    builder: builder,
  );
}

/// 前置确认：说明动作后果，返回用户是否确认。
Future<bool> pzConfirm(
  BuildContext context, {
  required String title,
  required String message,
  required String confirmLabel,
  String cancelLabel = '取消',
  bool primaryConfirm = true,
}) async {
  final confirmed = await showPzDialog<bool>(
    context: context,
    builder: (dialogContext) => PzDialogShell(
      title: title,
      actions: [
        PzButton(
          label: cancelLabel,
          tone: PzButtonTone.secondary,
          onPressed: () => Navigator.of(dialogContext).pop(false),
        ),
        PzButton(
          label: confirmLabel,
          tone: primaryConfirm ? PzButtonTone.primary : PzButtonTone.secondary,
          onPressed: () => Navigator.of(dialogContext).pop(true),
        ),
      ],
      children: [PzHint(message)],
    ),
  );
  return confirmed ?? false;
}
