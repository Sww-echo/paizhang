import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../domain/models.dart';
import '../domain/room_snapshot.dart';
import '../domain/settlement_calculator.dart';
import 'design.dart';
import 'presentation_helpers.dart';

/// 牌局切换时由父级按 session.id 换 key；回看只影响本页，不改动录入目标。
class SessionScoreboard extends StatefulWidget {
  const SessionScoreboard({
    required this.appBar,
    required this.data,
    required this.session,
    required this.sessions,
    required this.rounds,
    required this.totals,
    required this.actorId,
    required this.synced,
    required this.notice,
    required this.disabledReason,
    required this.onSwitch,
    required this.onRecord,
    required this.onTransfer,
    required this.onMultiTransfer,
    required this.onHistory,
    required this.onSettlement,
    super.key,
  });

  final PreferredSizeWidget appBar;
  final RoomSnapshot data;
  final GameSession session;
  final List<GameSession> sessions;
  final List<Round> rounds;
  final Map<String, int> totals;
  final String actorId;
  final bool synced;
  final Widget notice;
  final String? disabledReason;
  final ValueChanged<String> onSwitch;
  final VoidCallback onRecord;
  final ValueChanged<String> onTransfer;
  final VoidCallback onMultiTransfer;
  final VoidCallback onHistory;
  final VoidCallback onSettlement;

  @override
  State<SessionScoreboard> createState() => _SessionScoreboardState();
}

class _SessionScoreboardState extends State<SessionScoreboard> {
  final _strip = ScrollController(keepScrollOffset: false);
  late List<Round> _rounds;
  // null 始终跟随最新有效回合，历史选择按 ID 而非可能被同步改写的回合号保存。
  String? _selectedId;
  int _index = -1;
  Map<String, int>? _pastTotals;

  @override
  void initState() {
    super.initState();
    _loadRounds();
  }

  @override
  void didUpdateWidget(SessionScoreboard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.rounds != widget.rounds) _loadRounds();
  }

  @override
  void dispose() {
    _strip.dispose();
    super.dispose();
  }

  void _loadRounds() {
    _rounds = widget.rounds.where((r) => !r.isDeleted).toList()
      ..sort((a, b) {
        final order = a.number.compareTo(b.number);
        return order == 0 ? a.createdAt.compareTo(b.createdAt) : order;
      });
    final selected = _selectedId == null
        ? -1
        : _rounds.indexWhere((r) => r.id == _selectedId);
    _select(selected < 0 ? _rounds.length - 1 : selected);
  }

  void _select(int index) {
    _index = index;
    final latest = index == _rounds.length - 1;
    _selectedId = latest ? null : _rounds[index].id;
    _pastTotals = latest
        ? null
        : const SettlementCalculator()
              .calculate(_rounds.take(index + 1), widget.data.room.scoringMode)
              .totals;
    if (latest && _strip.hasClients && _strip.offset != 0) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && _strip.hasClients && _selectedId == null) {
          _strip.jumpTo(0);
        }
      });
    }
  }

  void _goTo(int index) {
    HapticFeedback.selectionClick();
    setState(() => _select(index));
  }

  bool get _reviewing => _selectedId != null;
  bool get _canInput =>
      !_reviewing &&
      widget.disabledReason == null &&
      !widget.data.room.isClosed;
  Round? get _current => _index < 0 ? null : _rounds[_index];

  Widget _heading(BuildContext context, int count) {
    final c = PzColors.of(context);
    final room = widget.data.room;
    final style = TextStyle(
      fontSize: 26,
      fontWeight: FontWeight.w700,
      height: 1.35,
      color: c.fg,
    );
    final title = widget.sessions.length == 1
        ? Text(widget.session.name, style: style)
        : DropdownButtonFormField<String>(
            key: ValueKey(widget.session.id),
            initialValue: widget.session.id,
            style: style,
            isExpanded: true,
            decoration: const InputDecoration(
              isDense: true,
              filled: false,
              contentPadding: EdgeInsets.zero,
              enabledBorder: InputBorder.none,
              focusedBorder: UnderlineInputBorder(),
            ),
            icon: Icon(Icons.keyboard_arrow_down_rounded, color: c.fg),
            items: [
              for (final session in widget.sessions)
                DropdownMenuItem(
                  value: session.id,
                  child: Text(session.name, overflow: TextOverflow.ellipsis),
                ),
            ],
            onChanged: (id) {
              if (id != null) widget.onSwitch(id);
            },
          );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(child: title),
            if (widget.synced) ...[
              const SizedBox(width: 10),
              Icon(Icons.cloud_done_outlined, size: 19, color: c.brand),
              const SizedBox(width: 5),
              Text(
                '已同步',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: c.brand,
                ),
              ),
            ],
          ],
        ),
        const SizedBox(height: 6),
        Text(
          '${room.gameType}   ·   $count 人   ·   ${pzAmountLabel(room.scoringMode)}',
          style: TextStyle(fontSize: 14, color: c.muted),
        ),
      ],
    );
  }

  Widget _roundPicker(BuildContext context) {
    final c = PzColors.of(context);
    final current = _current;
    final latest = _rounds.length - 1;
    final scaler = MediaQuery.textScalerOf(context);
    final extent = math.max(
      44.0,
      scaler.scale(16) *
              (_rounds.lastOrNull?.number.toString().length ?? 1) *
              .65 +
          18,
    );
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Row(
            children: [
              Expanded(
                child: Semantics(
                  liveRegion: true,
                  child: Wrap(
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: 8,
                    children: [
                      if (current == null)
                        const Text(
                          '尚无回合记录',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w600,
                          ),
                        )
                      else
                        Text.rich(
                          TextSpan(
                            children: [
                              const TextSpan(text: '第 '),
                              TextSpan(
                                text: '${current.number}',
                                style: pzMonoStyle(size: 22, color: c.brand),
                              ),
                              const TextSpan(text: ' 回合'),
                            ],
                          ),
                          style: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      if (_reviewing)
                        Text(
                          '回看中',
                          style: TextStyle(fontSize: 13, color: c.muted),
                        ),
                    ],
                  ),
                ),
              ),
              TextButton(
                style: TextButton.styleFrom(
                  padding: EdgeInsets.zero,
                  minimumSize: const Size(48, 48),
                ),
                onPressed: _reviewing ? () => _goTo(latest) : widget.onHistory,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(_reviewing ? '返回最新' : '回合记录'),
                    const Icon(Icons.chevron_right_rounded, size: 18),
                  ],
                ),
              ),
            ],
          ),
        ),
        if (current != null)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 9),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final scrolling =
                    extent * _rounds.length > constraints.maxWidth;
                final width = scrolling
                    ? extent
                    : math.min(64.0, constraints.maxWidth / _rounds.length);
                return Align(
                  alignment: Alignment.centerLeft,
                  child: SizedBox(
                    height: extent,
                    width: scrolling
                        ? constraints.maxWidth
                        : width * _rounds.length,
                    child: ListView.builder(
                      controller: _strip,
                      scrollDirection: Axis.horizontal,
                      reverse: true,
                      itemCount: _rounds.length,
                      itemExtent: width,
                      itemBuilder: (context, i) {
                        final index = latest - i;
                        final round = _rounds[index];
                        final selected = index == _index;
                        return Semantics(
                          selected: selected,
                          button: true,
                          label: '第 ${round.number} 回合',
                          child: InkWell(
                            key: ValueKey('round-${round.id}'),
                            borderRadius: BorderRadius.circular(extent / 2),
                            onTap: () => _goTo(index),
                            child: Center(
                              child: AnimatedContainer(
                                duration:
                                    MediaQuery.disableAnimationsOf(context)
                                    ? Duration.zero
                                    : const Duration(milliseconds: 160),
                                width: extent - 8,
                                height: extent - 8,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: selected
                                      ? c.brand
                                      : Colors.transparent,
                                ),
                                child: ExcludeSemantics(
                                  child: Text(
                                    '${round.number}',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                      color: selected ? c.onBrand : c.muted,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                );
              },
            ),
          ),
      ],
    );
  }

  Widget _summary(BuildContext context, int sum) {
    final c = PzColors.of(context);
    final mode = widget.data.room.scoringMode;
    final money = mode == ScoringMode.money;
    final color = money && sum != 0 ? c.warnInk : c.brand;
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 16, 12, 4),
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        runSpacing: 6,
        spacing: 10,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                !money
                    ? Icons.functions_rounded
                    : sum == 0
                    ? Icons.check_circle_outline_rounded
                    : Icons.error_outline_rounded,
                size: 18,
                color: color,
              ),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  !money
                      ? '本回合积分'
                      : sum == 0
                      ? '本回合已平账'
                      : '本回合未平账',
                  style: TextStyle(
                    fontSize: 14,
                    color: color,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          Text(
            '合计 ${pzSigned(sum)} ${pzScoreUnit(mode)}',
            style: TextStyle(fontSize: 14, color: c.muted),
          ),
        ],
      ),
    );
  }

  Widget _footer(BuildContext context, bool hasPeers) {
    final c = PzColors.of(context);
    final compact = _shortScreen(context);
    final disabled = widget.disabledReason;
    final hint = _reviewing
        ? '回看期间仅显示当时的累计${widget.data.room.scoringMode == ScoringMode.money ? '金额' : '积分'}'
        : disabled ??
              (_current == null
                  ? '点「记一局」录入第一回合。'
                  : hasPeers
                  ? '点牌友姓名，直接向对方转分'
                  : null);
    Widget shortcut(String label, IconData icon, VoidCallback? action) =>
        TextButton(
          style: TextButton.styleFrom(
            foregroundColor: c.fg,
            padding: const EdgeInsets.symmetric(vertical: 4),
            minimumSize: const Size(56, 56),
          ),
          onPressed: action,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 22),
              const SizedBox(height: 4),
              Text(
                label,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 13),
              ),
            ],
          ),
        );
    final record = FilledButton.icon(
      onPressed: _canInput ? widget.onRecord : null,
      icon: const Icon(Icons.add_rounded, size: 24),
      label: const Text(
        '记一局',
        style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
      ),
      style: FilledButton.styleFrom(
        minimumSize: const Size(48, 58),
        padding: const EdgeInsets.symmetric(horizontal: 10),
        shape: RoundedRectangleBorder(borderRadius: PzRadius.cardAll),
      ),
    );
    final large = MediaQuery.textScalerOf(context).scale(15) > 18;
    Widget slot(double width, Widget child) =>
        large ? Expanded(child: child) : SizedBox(width: width, child: child);
    return SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          20,
          compact ? 2 : 10,
          20,
          compact ? 4 : 20,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (hint != null &&
                (!compact || disabled != null || _reviewing)) ...[
              Text(
                hint,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 13, color: c.muted),
              ),
              const SizedBox(height: 14),
            ],
            if (_reviewing)
              PzButton(
                label: '回到第 ${_rounds.last.number} 回合',
                onPressed: () => _goTo(_rounds.length - 1),
              )
            else if (widget.data.room.isClosed)
              PzButton(label: '看结算', onPressed: widget.onSettlement)
            else ...[
              Row(
                children: [
                  slot(
                    64,
                    shortcut(
                      '多人转分',
                      Icons.swap_horiz_rounded,
                      _canInput && hasPeers ? widget.onMultiTransfer : null,
                    ),
                  ),
                  const SizedBox(width: 10),
                  slot(
                    56,
                    shortcut(
                      '看结算',
                      Icons.receipt_long_outlined,
                      widget.onSettlement,
                    ),
                  ),
                  if (!large) ...[
                    const SizedBox(width: 14),
                    Expanded(child: record),
                  ],
                ],
              ),
              if (large) record,
            ],
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final room = widget.data.room;
    final totals = _pastTotals ?? widget.totals;
    final current = _current;
    final changes = {
      for (final change in current?.changes ?? const <ScoreChange>[])
        change.playerId: change.value,
    };
    final active = {
      for (final m in room.members)
        if (m.isActive) m.userId,
    };
    final ids = <String>{
      for (final m in room.members)
        if (!_reviewing
            ? m.isActive
            : !m.joinedAt.isAfter(current!.createdAt) &&
                  (m.leftAt == null || m.leftAt!.isAfter(current.createdAt)))
          m.userId,
      ...totals.keys,
    }.toList();
    final order = {for (final (index, id) in ids.indexed) id: index};
    ids.sort((a, b) {
      final delta = (totals[b] ?? 0).compareTo(totals[a] ?? 0);
      return delta != 0 ? delta : order[a]!.compareTo(order[b]!);
    });
    var rank = 1;
    final rows = <Widget>[];
    for (final (index, id) in ids.indexed) {
      final score = totals[id] ?? 0;
      if (index > 0 && score != (totals[ids[index - 1]] ?? 0)) rank = index + 1;
      final mine = id == widget.actorId;
      final canTransfer = _canInput && !mine && active.contains(id);
      rows.add(
        _ScoreRow(
          key: ValueKey('player-$id'),
          rank: rank,
          name: profileName(id, widget.data.profiles),
          mine: mine,
          departed: !active.contains(id),
          total: score,
          delta: current == null ? null : changes[id] ?? 0,
          unit: pzScoreUnit(room.scoringMode),
          divider:
              !mine &&
              (index == ids.length - 1 || ids[index + 1] != widget.actorId),
          onTap: canTransfer ? () => widget.onTransfer(id) : null,
        ),
      );
    }
    return Scaffold(
      appBar: widget.appBar,
      bottomNavigationBar: Center(
        heightFactor: 1,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 800),
          child: _footer(context, active.length > 1),
        ),
      ),
      body: PzLedgerBackground(
        child: ListView(
          padding: EdgeInsets.fromLTRB(
            10,
            _shortScreen(context) ? 4 : 16,
            10,
            12,
          ),
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: widget.notice,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: _heading(context, ids.length),
            ),
            SizedBox(height: _shortScreen(context) ? 4 : 16),
            _roundPicker(context),
            SizedBox(height: _shortScreen(context) ? 6 : 20),
            _ScoreHeader(money: room.scoringMode == ScoringMode.money),
            ...rows,
            if (current != null)
              _summary(
                context,
                changes.values.fold<int>(0, (sum, v) => sum + v),
              ),
            if (current?.note?.trim().isNotEmpty ?? false)
              Padding(
                padding: const EdgeInsets.all(12),
                child: PzHint('备注：${current!.note}'),
              ),
          ],
        ),
      ),
    );
  }
}

bool _shortScreen(BuildContext context) =>
    MediaQuery.sizeOf(context).height -
        MediaQuery.viewPaddingOf(context).vertical <
    780;

bool _stackScores(BuildContext context) =>
    MediaQuery.textScalerOf(context).scale(15) > 21;

class _ScoreHeader extends StatelessWidget {
  const _ScoreHeader({required this.money});
  final bool money;

  @override
  Widget build(BuildContext context) {
    final c = PzColors.of(context);
    return Container(
      constraints: const BoxConstraints(minHeight: 40),
      margin: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: c.fg)),
      ),
      child: DefaultTextStyle.merge(
        style: TextStyle(
          fontSize: 13,
          color: c.muted,
          fontWeight: FontWeight.w500,
        ),
        child: _stackScores(context)
            ? const Text('累计排名')
            : _Columns(
                rank: const Text('名次'),
                player: const Text('牌友'),
                delta: const Text('本回合'),
                total: Text(money ? '累计金额' : '累计积分'),
              ),
      ),
    );
  }
}

class _Columns extends StatelessWidget {
  const _Columns({
    required this.rank,
    required this.player,
    required this.delta,
    required this.total,
  });
  final Widget rank;
  final Widget player;
  final Widget delta;
  final Widget total;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      SizedBox(
        width: math.max(42.0, MediaQuery.textScalerOf(context).scale(30)),
        child: rank,
      ),
      Expanded(flex: 62, child: player),
      Expanded(
        flex: 38,
        child: Align(alignment: Alignment.centerRight, child: delta),
      ),
      Expanded(
        flex: 52,
        child: Align(alignment: Alignment.centerRight, child: total),
      ),
    ],
  );
}

class _ScoreRow extends StatelessWidget {
  const _ScoreRow({
    super.key,
    required this.name,
    required this.rank,
    required this.mine,
    required this.departed,
    required this.total,
    required this.delta,
    required this.unit,
    required this.divider,
    required this.onTap,
  });
  final String name;
  final int rank;
  final bool mine;
  final bool departed;
  final int total;
  final int? delta;
  final String unit;
  final bool divider;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final c = PzColors.of(context);
    final position = Padding(
      padding: const EdgeInsets.only(left: 4),
      child: Text(
        '$rank',
        style: pzMonoStyle(size: 19, weight: FontWeight.w600, color: c.muted),
      ),
    );
    final identity = Row(
      children: [
        Flexible(
          child: Text(
            name,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w600),
          ),
        ),
        const SizedBox(width: 6),
        if (mine)
          Text(
            '我',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: c.brand,
            ),
          )
        else if (departed)
          Text('已离开', style: TextStyle(fontSize: 12, color: c.muted))
        else if (onTap != null)
          Icon(Icons.north_east_rounded, size: 15, color: c.muted),
      ],
    );
    final change = delta == null
        ? Text('—', style: TextStyle(color: c.muted))
        : PzScoreText(delta!, size: 18);
    final accumulated = PzScoreText(total, size: PzTheme.totalSize);
    final stacked =
        _stackScores(context) ||
        total.abs() >= 100000 ||
        (delta?.abs() ?? 0) >= 100000;
    return Semantics(
      container: true,
      button: onTap != null,
      onTap: onTap,
      excludeSemantics: true,
      label:
          '第 $rank 名，$name${mine ? '，我' : ''}${departed ? '，已离开' : ''}，${delta == null ? '' : '本回合 ${pzSigned(delta!)} $unit，'}累计 ${pzSigned(total)} $unit',
      hint: onTap == null ? null : '向$name转分',
      child: Material(
        color: mine ? c.tint : Colors.transparent,
        borderRadius: PzRadius.cardAll,
        child: InkWell(
          onTap: onTap,
          borderRadius: PzRadius.cardAll,
          child: Container(
            constraints: BoxConstraints(
              minHeight: _shortScreen(context) ? 64 : 82,
            ),
            margin: const EdgeInsets.symmetric(horizontal: 12),
            padding: EdgeInsets.symmetric(
              vertical: _shortScreen(context) ? 5 : 9,
            ),
            decoration: BoxDecoration(
              border: divider
                  ? Border(bottom: BorderSide(color: c.hair))
                  : null,
            ),
            child: stacked
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          position,
                          const SizedBox(width: 12),
                          Expanded(child: identity),
                        ],
                      ),
                      for (final (label, value) in [
                        ('本回合', change),
                        ('累计', accumulated),
                      ])
                        Row(
                          children: [
                            Text(
                              label,
                              style: TextStyle(fontSize: 13, color: c.muted),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Align(
                                alignment: Alignment.centerRight,
                                child: FittedBox(
                                  fit: BoxFit.scaleDown,
                                  child: value,
                                ),
                              ),
                            ),
                          ],
                        ),
                    ],
                  )
                : _Columns(
                    rank: position,
                    player: identity,
                    delta: FittedBox(fit: BoxFit.scaleDown, child: change),
                    total: FittedBox(fit: BoxFit.scaleDown, child: accumulated),
                  ),
          ),
        ),
      ),
    );
  }
}
