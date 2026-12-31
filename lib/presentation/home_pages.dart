import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show HapticFeedback;

import '../application/app_services.dart';
import '../domain/invite_service.dart';
import '../domain/models.dart';
import '../infrastructure/backend/app_error_mapper.dart';
import 'avatar_widgets.dart';
import 'common_widgets.dart';
import 'design.dart';
import 'presentation_helpers.dart';
import 'profile_page.dart';
import 'room_page.dart';
import 'room_widgets.dart';

class ConnectedHomeShell extends StatefulWidget {
  const ConnectedHomeShell({required this.services, super.key});

  final AppServices services;

  @override
  State<ConnectedHomeShell> createState() => _ConnectedHomeShellState();
}

class _ConnectedHomeShellState extends State<ConnectedHomeShell> {
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    unawaited(
      widget.services.loadRooms().catchError((Object _) => const <Room>[]),
    );
  }

  void _showMessage(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  void _select(int index) {
    if (index == _selectedIndex) return;
    FocusManager.instance.primaryFocus?.unfocus();
    unawaited(HapticFeedback.selectionClick());
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      ConnectedHomePage(
        services: widget.services,
        onMessage: _showMessage,
        onRoomsChanged: widget.services.invalidateRooms,
        onOpenRooms: () => _select(1),
        onOpenProfile: () => _select(2),
      ),
      ConnectedRoomsPage(services: widget.services, onMessage: _showMessage),
      ConnectedProfilePage(services: widget.services),
    ];
    const destinations = [
      NavigationDestination(
        icon: Icon(Icons.dashboard_outlined),
        selectedIcon: Icon(Icons.dashboard_rounded),
        label: '牌局',
      ),
      NavigationDestination(
        icon: Icon(Icons.groups_outlined),
        selectedIcon: Icon(Icons.groups_rounded),
        label: '房间',
      ),
      NavigationDestination(
        icon: Icon(Icons.person_outline_rounded),
        selectedIcon: Icon(Icons.person_rounded),
        label: '我的',
      ),
    ];
    final expanded = MediaQuery.sizeOf(context).width >= 900;
    final c = PzColors.of(context);
    return Scaffold(
      body: SafeArea(
        child: Row(
          children: [
            if (expanded) ...[
              NavigationRail(
                selectedIndex: _selectedIndex,
                onDestinationSelected: _select,
                labelType: NavigationRailLabelType.all,
                scrollable: true,
                groupAlignment: -.75,
                destinations: [
                  for (final item in destinations)
                    NavigationRailDestination(
                      icon: item.icon,
                      selectedIcon: item.selectedIcon,
                      label: Text(item.label),
                    ),
                ],
              ),
              const VerticalDivider(width: 1),
            ],
            Expanded(
              child: IndexedStack(index: _selectedIndex, children: pages),
            ),
          ],
        ),
      ),
      bottomNavigationBar: expanded
          ? null
          : DecoratedBox(
              decoration: BoxDecoration(
                color: c.surface,
                border: Border(top: BorderSide(color: c.hair)),
              ),
              child: Padding(
                padding: const EdgeInsets.only(top: 1),
                child: NavigationBar(
                  selectedIndex: _selectedIndex,
                  onDestinationSelected: _select,
                  destinations: destinations,
                ),
              ),
            ),
    );
  }
}

class ConnectedHomePage extends StatelessWidget {
  const ConnectedHomePage({
    required this.services,
    required this.onMessage,
    required this.onRoomsChanged,
    required this.onOpenRooms,
    this.onOpenProfile,
    super.key,
  });

  final AppServices services;
  final ValueChanged<String> onMessage;
  final VoidCallback onRoomsChanged;
  final VoidCallback onOpenRooms;
  final VoidCallback? onOpenProfile;

  @override
  Widget build(BuildContext context) {
    final c = PzColors.of(context);
    return _RoomListView(
      services: services,
      onMessage: onMessage,
      builder: (context, rooms, state) {
        final open = rooms.where((room) => !room.isClosed).toList();
        final featured =
            open
                .where((room) => room.status == RoomStatus.active)
                .firstOrNull ??
            open.firstOrNull;
        final others = open.where((room) => room != featured).take(2);
        return [
          PzPageHeader(
            title: '牌账',
            action: ValueListenableBuilder(
              valueListenable: services.session,
              builder: (context, user, _) => TextButton(
                onPressed: onOpenProfile,
                style: TextButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  minimumSize: const Size(48, 48),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 104),
                      child: Text(
                        user?.nickname ?? '牌友',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(color: c.muted),
                      ),
                    ),
                    const SizedBox(width: 10),
                    UserAvatar(
                      name: user?.nickname ?? '牌友',
                      avatarUrl: user?.avatarUrl,
                      avatarKey: user?.avatarKey,
                      radius: 18,
                    ),
                  ],
                ),
              ),
            ),
          ),
          if (state != null && featured != null) state,
          if (featured == null && state != null)
            state
          else
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        featured?.name ?? '还没有进行中的房间',
                        style: TextStyle(
                          color: c.fg,
                          fontSize: featured == null ? 22 : 27,
                          height: 1.3,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    if (featured != null) ...[
                      const SizedBox(width: 12),
                      PzPill(
                        roomStatusLabel(featured.status),
                        tone: featured.status == RoomStatus.active
                            ? PzPillTone.current
                            : PzPillTone.grey,
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  featured == null
                      ? '创建房间邀请牌友，或用邀请码加入。'
                      : '${featured.gameType}   ·   ${featured.members.where((m) => m.isActive).length} 人   ·   ${pzAmountLabel(featured.scoringMode)}',
                  style: TextStyle(fontSize: 14, color: c.muted),
                ),
                if (featured != null) ...[
                  const SizedBox(height: 22),
                  PzButton(
                    icon: Icons.arrow_forward_rounded,
                    label: featured.status == RoomStatus.active
                        ? '进入记分台'
                        : '进入房间',
                    minHeight: 58,
                    onPressed: () =>
                        _openRoom(context, services, featured, onRoomsChanged),
                  ),
                ],
              ],
            ),
          const SizedBox(height: 12),
          _RoomActions(
            services: services,
            onMessage: onMessage,
            onChanged: onRoomsChanged,
            primary: featured == null,
          ),
          const SizedBox(height: 20),
          if (others.isNotEmpty) ...[
            PzSectionTitle(
              '进行中的房间',
              action: TextButton(
                onPressed: onOpenRooms,
                child: const Text('全部房间'),
              ),
            ),
            const SizedBox(height: 4),
            PzBoard(
              children: [
                for (final room in others)
                  ConnectedRoomTile(
                    room: room,
                    onTap: () =>
                        _openRoom(context, services, room, onRoomsChanged),
                  ),
                if (open.length > 3)
                  TextButton(
                    onPressed: onOpenRooms,
                    child: Text('还有 ${open.length - 3} 个房间'),
                  ),
              ],
            ),
            const SizedBox(height: 24),
          ],
          const PzSectionTitle('记录与恢复'),
          const SizedBox(height: 12),
          RecordLinks(services: services),
        ];
      },
    );
  }
}

class ConnectedRoomsPage extends StatefulWidget {
  const ConnectedRoomsPage({
    required this.services,
    required this.onMessage,
    super.key,
  });
  final AppServices services;
  final ValueChanged<String> onMessage;

  @override
  State<ConnectedRoomsPage> createState() => _ConnectedRoomsPageState();
}

class _ConnectedRoomsPageState extends State<ConnectedRoomsPage> {
  final _search = TextEditingController();

  @override
  void initState() {
    super.initState();
    // IndexedStack 在首次构建时挂载两个页面，共享同一次房间加载。
    unawaited(
      widget.services.loadRooms().catchError((Object _) => const <Room>[]),
    );
  }

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final services = widget.services;
    return _RoomListView(
      services: services,
      onMessage: widget.onMessage,
      builder: (context, rooms, state) {
        final query = _search.text.trim().toLowerCase();
        final results =
            rooms
                .where(
                  (r) =>
                      '${r.name} ${r.gameType}'.toLowerCase().contains(query),
                )
                .toList()
              ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
        final open = results.where((r) => !r.isClosed);
        final closed = results.where((r) => r.isClosed);
        Widget group(String title, Iterable<Room> values) => PzBoard(
          title: title,
          children: [
            for (final room in values)
              ConnectedRoomTile(
                room: room,
                onTap: () => _openRoom(
                  context,
                  services,
                  room,
                  services.invalidateRooms,
                ),
              ),
          ],
        );
        return [
          const PzPageHeader(title: '我的房间'),
          _RoomActions(
            services: services,
            onMessage: widget.onMessage,
            onChanged: services.invalidateRooms,
            primary: true,
          ),
          const SizedBox(height: 20),
          if (rooms.length > 4 || _search.text.isNotEmpty) ...[
            TextField(
              controller: _search,
              onChanged: (_) => setState(() {}),
              textInputAction: TextInputAction.search,
              decoration: InputDecoration(
                hintText: '搜索房间名或玩法',
                prefixIcon: const Icon(Icons.search_rounded),
                suffixIcon: _search.text.isEmpty
                    ? null
                    : IconButton(
                        tooltip: '清空搜索',
                        icon: const Icon(Icons.close_rounded),
                        onPressed: () => setState(_search.clear),
                      ),
              ),
            ),
            const SizedBox(height: 16),
          ],
          ?state,
          if (results.isEmpty && state == null)
            PzBoard(
              children: [
                PzBoardRow(
                  title: query.isEmpty ? '还没有房间' : '没有匹配的房间',
                  detail: query.isEmpty ? '创建一个房间，或向牌友索取邀请码。' : '换个房间名或玩法试试。',
                ),
              ],
            ),
          if (open.isNotEmpty) group('已加入 · ${open.length}', open),
          if (closed.isNotEmpty) ...[
            const SizedBox(height: 16),
            group('已关闭 · ${closed.length}', closed),
          ],
          if (rooms.isNotEmpty) ...[
            const SizedBox(height: 16),
            const PzHint('离开房间后，仍可在「历史记录」中查看牌局。'),
          ],
        ];
      },
    );
  }
}

class _RoomListView extends StatelessWidget {
  const _RoomListView({
    required this.services,
    required this.onMessage,
    required this.builder,
  });
  final AppServices services;
  final ValueChanged<String> onMessage;
  final List<Widget> Function(BuildContext, List<Room>, Widget?) builder;

  @override
  Widget build(BuildContext context) {
    return PzLedgerBackground(
      child: RefreshIndicator(
        onRefresh: () async {
          try {
            await services.loadRooms(force: true);
          } catch (error) {
            if (context.mounted && services.roomsError.value == null) {
              onMessage(mapAppError(error).message);
            }
          }
        },
        child: ListenableBuilder(
          listenable: Listenable.merge([
            services.roomList,
            services.roomsLoading,
            services.roomsError,
          ]),
          builder: (context, _) {
            final rooms = services.roomList.value;
            final error = services.roomsError.value;
            Widget? state;
            if (error != null) {
              state = Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: ErrorCard(
                  message: error.message,
                  onRetry: services.invalidateRooms,
                ),
              );
            } else if (services.roomsLoading.value && rooms.isEmpty) {
              state = const SizedBox(
                height: 120,
                child: Center(
                  child: CircularProgressIndicator(semanticsLabel: '正在加载房间'),
                ),
              );
            }
            return ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
              children: builder(context, rooms, state),
            );
          },
        ),
      ),
    );
  }
}

Future<void> _openRoom(
  BuildContext context,
  AppServices services,
  Room room,
  VoidCallback onChanged,
) async {
  FocusScope.of(context).unfocus();
  await Navigator.of(context).push(
    PzPageRoute(
      builder: (_) => ConnectedRoomPage(services: services, room: room),
    ),
  );
  if (context.mounted) onChanged();
}

class _RoomActions extends StatefulWidget {
  const _RoomActions({
    required this.services,
    required this.onMessage,
    required this.onChanged,
    required this.primary,
  });
  final AppServices services;
  final ValueChanged<String> onMessage;
  final VoidCallback onChanged;
  final bool primary;

  @override
  State<_RoomActions> createState() => _RoomActionsState();
}

class _RoomActionsState extends State<_RoomActions>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;
  bool? _creating;
  RoomFormValue? _draft;
  String _invite = '';

  Future<void> _run({required bool create}) async {
    if (_creating != null) return;
    FocusScope.of(context).unfocus();
    if (create) {
      final value = await showPzDialog<RoomFormValue>(
        context: context,
        builder: (_) => RoomFormDialog(
          initialName: _draft?.name ?? '',
          initialGameType: _draft?.gameType ?? '掼蛋',
          initialScoringMode: _draft?.scoringMode ?? ScoringMode.points,
        ),
      );
      if (!mounted || value == null) return;
      _draft = value;
    } else {
      final value = await showPzDialog<String>(
        context: context,
        builder: (_) => JoinRoomDialog(initialValue: _invite),
      );
      if (!mounted || value == null) return;
      _invite = value;
    }
    setState(() => _creating = create);
    try {
      final repository = widget.services.rooms!;
      final Room room;
      if (create) {
        final value = _draft!;
        room = await repository.createRoom(
          name: value.name,
          gameType: value.gameType,
          scoringMode: value.scoringMode,
        );
        _draft = null;
      } else {
        final token = const InviteService().extractToken(_invite);
        final id = token == null
            ? await repository.joinByCode(_invite)
            : await repository.joinByToken(token);
        if (!mounted) return;
        room = await repository.getRoom(id);
        _invite = '';
      }
      if (!mounted) return;
      widget.onChanged();
      await _openRoom(context, widget.services, room, widget.onChanged);
    } catch (error) {
      if (mounted) widget.onMessage(mapAppError(error).message);
    } finally {
      if (mounted) setState(() => _creating = null);
    }
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final actions = [
      ConnectedActionButton(
        icon: Icons.add_rounded,
        label: '创建房间',
        primary: widget.primary,
        busy: _creating == true,
        busyLabel: '正在创建…',
        onPressed: _creating == null ? () => _run(create: true) : null,
      ),
      ConnectedActionButton(
        icon: Icons.login_rounded,
        label: '加入房间',
        busy: _creating == false,
        busyLabel: '正在加入…',
        onPressed: _creating == null ? () => _run(create: false) : null,
      ),
    ];
    if (MediaQuery.textScalerOf(context).scale(15) > 20) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [actions.first, const SizedBox(height: 8), actions.last],
      );
    }
    return Row(
      children: [
        Expanded(child: actions.first),
        const SizedBox(width: 12),
        Expanded(child: actions.last),
      ],
    );
  }
}
