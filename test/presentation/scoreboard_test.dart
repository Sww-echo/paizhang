import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:paizhang/domain/models.dart';
import 'package:paizhang/domain/room_snapshot.dart';
import 'package:paizhang/domain/settlement_calculator.dart';
import 'package:paizhang/presentation/design.dart';
import 'package:paizhang/presentation/scoreboard.dart';

import '../support/fakes.dart';

void main() {
  int transfers = 0;
  Future<void> mount(
    WidgetTester tester,
    List<Round> rounds, {
    bool departed = false,
    bool readOnly = false,
    ScoringMode mode = ScoringMode.money,
    double scale = 1,
    Size size = const Size(390, 844),
  }) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = size;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final fixture = fixtureSnapshot(rounds: rounds);
    final room = Room(
      id: fixture.room.id,
      name: '测试房间',
      ownerId: ownerId,
      gameType: '掼蛋',
      scoringMode: mode,
      createdAt: fixtureDate,
      members: [
        fixture.room.members.first,
        fixture.room.members.last.copyWith(
          leftAt: departed ? fixtureDate.add(const Duration(hours: 1)) : null,
        ),
      ],
    );
    final snapshot = RoomSnapshot(
      room: room,
      profiles: fixture.profiles,
      sessions: fixture.sessions,
      rounds: rounds,
    );
    await tester.pumpWidget(
      MaterialApp(
        theme: PzTheme.light(),
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context)
              .copyWith(textScaler: TextScaler.linear(scale)),
          child: child!,
        ),
        home: SessionScoreboard(
          appBar: AppBar(title: Text(room.name)),
          data: snapshot,
          session: fixture.sessions.single,
          sessions: fixture.sessions,
          rounds: rounds,
          totals: const SettlementCalculator().calculate(rounds, mode).totals,
          actorId: ownerId,
          synced: false,
          notice: const SizedBox.shrink(),
          disabledReason: readOnly ? '当前仅房主可以录入分数' : null,
          onSwitch: (_) {},
          onRecord: () {},
          onTransfer: (_) => transfers++,
          onMultiTransfer: () {},
          onHistory: () {},
          onSettlement: () {},
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  }

  Finder player(String id) => find.byKey(ValueKey('player-$id'));
  Finder score(String id, String value) =>
      find.descendant(of: player(id), matching: find.text(value));
  Finder chip(String id) => find.byKey(ValueKey('round-$id'));

  testWidgets('按真实回合号累计，撤销不参与排名；回看锁定，回到最新恢复转分', (tester) async {
    transfers = 0;
    final rounds = [
      fixtureRound(id: 'r3', number: 3, value: -18),
      fixtureRound(
        id: 'r2',
        number: 2,
        value: 88,
      ).copyWith(deletedAt: fixtureDate),
      fixtureRound(id: 'r1', number: 1, value: 12),
    ];
    await mount(tester, rounds);
    expect(chip('r2'), findsNothing);
    expect(score(ownerId, '−18'), findsOneWidget);
    expect(score(ownerId, '−6'), findsOneWidget);
    expect(
      tester.getTopLeft(player(memberId)).dy,
      lessThan(tester.getTopLeft(player(ownerId)).dy),
    );
    await tester.tap(chip('r1'));
    await tester.pumpAndSettle();
    expect(find.text('回看中'), findsOneWidget);
    expect(find.text('记一局'), findsNothing);
    expect(find.text('多人转分'), findsNothing);
    expect(score(ownerId, '+12'), findsNWidgets(2));
    expect(
      tester.getTopLeft(player(ownerId)).dy,
      lessThan(tester.getTopLeft(player(memberId)).dy),
    );
    await tester.tap(player(memberId));
    expect(transfers, 0);
    await mount(tester, [
      ...rounds,
      fixtureRound(id: 'r4', number: 4, value: 13),
    ]);
    expect(score(ownerId, '+12'), findsNWidgets(2));
    await tester.tap(find.text('回到第 4 回合'));
    await tester.pumpAndSettle();
    expect(score(ownerId, '+7'), findsOneWidget);
    await tester.tap(player(memberId));
    expect(transfers, 1);
    expect(find.text('记一局'), findsOneWidget);
    expect(find.text('已同步'), findsNothing);
  });

  testWidgets('选择的回合被撤销后跟随最新；允许积分不平账，未参与记零', (tester) async {
    final first = fixtureRound();
    final later = fixtureRound(
      id: 'r2',
      number: 2,
    ).copyWith(changes: const [ScoreChange(playerId: ownerId, value: 25)]);
    await mount(tester, [first, later], mode: ScoringMode.points);
    await tester.tap(chip('round-1'));
    await tester.pumpAndSettle();
    await mount(tester, [
      first.copyWith(deletedAt: fixtureDate),
      later,
    ], mode: ScoringMode.points);
    expect(find.text('回看中'), findsNothing);
    expect(find.text('合计 +25 分'), findsOneWidget);
    expect(find.text('本回合未平账'), findsNothing);
    expect(score(memberId, '0'), findsNWidgets(2));
  });

  testWidgets('零回合保留并列名次和权限限制，离开成员保留分数但禁止转分', (tester) async {
    transfers = 0;
    await mount(tester, [], readOnly: true);
    expect(find.text('尚无回合记录'), findsOneWidget);
    expect(find.text('1'), findsNWidgets(2));
    expect(find.text('本回合已平账'), findsNothing);
    await tester.tap(player(memberId));
    await mount(tester, [fixtureRound()], departed: true);
    expect(find.text('已离开'), findsOneWidget);
    expect(score(memberId, '−10'), findsNWidgets(2));
    await tester.tap(player(memberId));
    expect(transfers, 0);
  });

  testWidgets('长回合默认显示最新，可滑动回看，窄屏大字号和横屏不溢出', (tester) async {
    final rounds = [
      for (int i = 1; i <= 120; i++)
        fixtureRound(id: 'r$i', number: i, value: 100000),
    ];
    await mount(tester, rounds, size: const Size(320, 568));
    expect(chip('r120').hitTestable(), findsOneWidget);
    await tester.drag(find.byType(ListView).last, const Offset(230, 0));
    await tester.pumpAndSettle();
    expect(chip('r120').hitTestable(), findsNothing);
    await mount(tester, rounds, size: const Size(320, 568), scale: 2);
    await tester.drag(find.byType(ListView).first, const Offset(0, -420));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    await mount(tester, rounds, size: const Size(844, 390), scale: 1.3);
  });
}
