import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:kawan_domain/kawan_domain.dart';

import 'l10n/app_localizations.dart';
import 'map_canvas.dart';

const ink = Color(0xff102630);
const teal = Color(0xff006b63);
const canvas = Color(0xfff5f9fa);

class KawanApp extends StatefulWidget {
  const KawanApp({super.key});
  @override
  State<KawanApp> createState() => _KawanAppState();
}

class _KawanAppState extends State<KawanApp> {
  Locale locale = const Locale('id');
  ThemeMode theme = ThemeMode.light;
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Kawan Atlas',
    debugShowCheckedModeBanner: false,
    locale: locale,
    supportedLocales: AppLocalizations.supportedLocales,
    localizationsDelegates: const [
      AppLocalizations.delegate,
      GlobalMaterialLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
      GlobalCupertinoLocalizations.delegate,
    ],
    themeMode: theme,
    theme: ThemeData(
      colorScheme: ColorScheme.fromSeed(
        seedColor: teal,
        primary: teal,
        surface: Colors.white,
      ),
      scaffoldBackgroundColor: canvas,
      useMaterial3: true,
      textTheme: const TextTheme(bodyMedium: TextStyle(fontSize: 16)),
    ),
    darkTheme: ThemeData(
      colorScheme: ColorScheme.fromSeed(
        seedColor: const Color(0xff69e3c9),
        primary: const Color(0xff69e3c9),
        brightness: Brightness.dark,
      ),
      scaffoldBackgroundColor: const Color(0xff091820),
      useMaterial3: true,
      textTheme: const TextTheme(bodyMedium: TextStyle(fontSize: 16)),
    ),
    home: DemoShell(
      changeLanguage: (value) => setState(() => locale = Locale(value)),
      changeTheme: () => setState(
        () =>
            theme = theme == ThemeMode.light ? ThemeMode.dark : ThemeMode.light,
      ),
      dark: theme == ThemeMode.dark,
    ),
  );
}

class DemoShell extends StatefulWidget {
  const DemoShell({
    super.key,
    required this.changeLanguage,
    required this.changeTheme,
    required this.dark,
  });
  final ValueChanged<String> changeLanguage;
  final VoidCallback changeTheme;
  final bool dark;
  @override
  State<DemoShell> createState() => _DemoShellState();
}

class _DemoShellState extends State<DemoShell> {
  final clock = DemoClock();
  AgePath path = AgePath.unresolved;
  DateTime? selectedDate;
  bool syntheticAdult = false, answer = false, completed = false, isMap = false;
  bool stepFree = false, beginner = false, free = false, seated = false;
  int tab = 0;
  int? vote;
  bool pollClosed = false, published = false;
  String district = 'all';
  String? eventId;
  final events = {for (final e in demoEvents()) e.id: e};
  final plans = <String, DemoPlan>{};
  final pendingReports = <String>{};
  final ballots = <int>[0, 0, 0, 0, 0, 0, 1, 1, 1];
  bool helpOpen = false;

  AppLocalizations get t => AppLocalizations.of(context)!;
  void enter() {
    final chosen = agePath(selectedDate, DateTime.now());
    setState(() {
      path = chosen;
      selectedDate = null;
    });
  }

  void family() => setState(() {
    path = AgePath.child;
    syntheticAdult = false;
    answer = false;
    completed = false;
    eventId = null;
    tab = 0;
    vote = null;
    pollClosed = false;
    published = false;
    pendingReports.clear();
    plans.clear();
    ballots
      ..clear()
      ..addAll([0, 0, 0, 0, 0, 0, 1, 1, 1]);
    events
      ..clear()
      ..addEntries(demoEvents().map((e) => MapEntry(e.id, e)));
  });
  void reset() => setState(() {
    clock.reset();
    plans.clear();
    vote = null;
    pollClosed = false;
    published = false;
    pendingReports.clear();
    completed = false;
    eventId = null;
    events
      ..clear()
      ..addEntries(demoEvents().map((e) => MapEntry(e.id, e)));
    ballots
      ..clear()
      ..addAll([0, 0, 0, 0, 0, 0, 1, 1, 1]);
  });
  void cancel() => setState(() {
    events['loop'] = events['loop']!.withStatus(EventStatus.cancelled);
    if (plans.containsKey('loop')) plans['loop'] = plans['loop']!.cancel();
  });
  void save(DemoEvent e) =>
      setState(() => plans.putIfAbsent(e.id, () => DemoPlan(e.id)));
  void select(int index) => setState(() {
    tab = index;
    eventId = null;
  });
  void openHelp() => setState(() => helpOpen = true);

  @override
  Widget build(BuildContext context) {
    final adult = path == AgePath.adult && syntheticAdult;
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            const Icon(Icons.explore_outlined),
            const SizedBox(width: 8),
            Text(
              t.appTitle,
              style: const TextStyle(fontWeight: FontWeight.w800),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: t.help,
            onPressed: openHelp,
            icon: const Icon(Icons.health_and_safety_outlined),
          ),
        ],
      ),
      body: SafeArea(
        child: helpOpen
            ? _help()
            : path == AgePath.unresolved
            ? _welcome()
            : path == AgePath.underSeven
            ? _caregiver()
            : path == AgePath.child || path == AgePath.teen
            ? _family()
            : !syntheticAdult
            ? _first()
            : _adultPage(),
      ),
      bottomNavigationBar: adult && !helpOpen
          ? NavigationBar(
              selectedIndex: tab,
              onDestinationSelected: select,
              destinations: [
                NavigationDestination(
                  icon: const Icon(Icons.wb_sunny_outlined),
                  label: t.today,
                ),
                NavigationDestination(
                  icon: const Icon(Icons.map_outlined),
                  label: t.map,
                ),
                NavigationDestination(
                  icon: const Icon(Icons.edit_note),
                  label: t.track,
                ),
                NavigationDestination(
                  icon: const Icon(Icons.menu_book_outlined),
                  label: t.learn,
                ),
                NavigationDestination(
                  icon: const Icon(Icons.person_outline),
                  label: t.me,
                ),
              ],
            )
          : null,
    );
  }

  Widget _page(List<Widget> children) => ListView(
    padding: const EdgeInsets.fromLTRB(20, 12, 20, 40),
    children: [
      Text(
        t.demo,
        style: TextStyle(
          color: Theme.of(context).colorScheme.primary,
          fontWeight: FontWeight.bold,
          letterSpacing: 1.4,
          fontSize: 12,
        ),
      ),
      const SizedBox(height: 20),
      ...children,
    ],
  );
  Widget _heading(String title, String subtitle) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        title,
        style: Theme.of(context).textTheme.headlineMedium
            ?.copyWith(fontWeight: FontWeight.w800),
      ),
      const SizedBox(height: 10),
      Text(subtitle),
      const SizedBox(height: 22),
    ],
  );
  Widget _card(List<Widget> children) => Card(
    child: Padding(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: children,
      ),
    ),
  );
  Widget _button(
    String title,
    VoidCallback action, {
    IconData icon = Icons.arrow_forward,
  }) => Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: SizedBox(
      width: double.infinity,
      child: FilledButton.icon(
        onPressed: action,
        icon: Icon(icon),
        label: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Text(title),
        ),
      ),
    ),
  );
  Widget _outline(
    String title,
    VoidCallback action, {
    IconData icon = Icons.arrow_forward,
  }) => Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: SizedBox(
      width: double.infinity,
      child: OutlinedButton.icon(
        onPressed: action,
        icon: Icon(icon),
        label: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Text(title),
        ),
      ),
    ),
  );
  Widget _welcome() => _page([
    const SizedBox(height: 12),
    const Icon(Icons.spa_outlined, size: 70, color: teal),
    const SizedBox(height: 24),
    _heading(t.welcome, t.subtitle),
    _card([Text(t.privacy), const SizedBox(height: 10), Text(t.ageHelp)]),
    const SizedBox(height: 18),
    SegmentedButton<String>(
      segments: const [
        ButtonSegment(value: 'id', label: Text('Bahasa Indonesia')),
        ButtonSegment(value: 'en', label: Text('English')),
      ],
      selected: {Localizations.localeOf(context).languageCode},
      onSelectionChanged: (value) => widget.changeLanguage(value.first),
    ),
    const SizedBox(height: 20),
    _outline(
      selectedDate == null
          ? t.chooseBirth
          : '${t.birth}: ${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}',
      () async {
        final picked = await showDatePicker(
          context: context,
          initialDate: DateTime(2000),
          firstDate: DateTime(1900),
          lastDate: DateTime.now(),
        );
        if (picked != null) setState(() => selectedDate = picked);
      },
      icon: Icons.calendar_today_outlined,
    ),
    _button(t.continueLabel, enter),
  ]);
  Widget _caregiver() => _page([
    _heading(t.caregiver, t.caregiverBody),
    _outline(t.help, openHelp, icon: Icons.health_and_safety_outlined),
    _outline(t.exit, () => setState(() => path = AgePath.unresolved)),
  ]);
  Widget _family() => _page([
    _heading(t.familyTitle, t.familyBody),
    _card([
      Text(t.familyQuestion, style: Theme.of(context).textTheme.titleLarge),
      const SizedBox(height: 12),
      ...[
        Icons.directions_walk,
        Icons.accessible_forward,
        Icons.self_improvement,
      ].map(
        (icon) => IconButton(
          onPressed: () => setState(() => answer = true),
          icon: Icon(icon),
          iconSize: 42,
          tooltip: t.familyQuestion,
        ),
      ),
      if (answer) Text(t.familyAnswer),
    ]),
    const SizedBox(height: 16),
    _outline(t.help, openHelp),
    _outline(
      t.exit,
      () => setState(() {
        path = AgePath.unresolved;
        answer = false;
        completed = false;
      }),
    ),
  ]);
  Widget _first() => _page([
    _heading(t.moveTitle, t.idea),
    _card([
      Text(t.question, style: Theme.of(context).textTheme.titleLarge),
      const SizedBox(height: 16),
      if (answer) Text(t.answer),
      TextButton(
        onPressed: () => setState(() => answer = true),
        child: Text(t.showAnswer),
      ),
      TextButton(
        onPressed: () => setState(() => answer = true),
        child: Text(t.skipQuestion),
      ),
    ]),
    const SizedBox(height: 12),
    Text(t.source),
    Text(t.unreviewed, style: Theme.of(context).textTheme.bodySmall),
    const SizedBox(height: 20),
    _button(
      t.solo,
      () => setState(() {
        syntheticAdult = true;
        tab = 0;
      }),
    ),
    _outline(
      t.findGroup,
      () => setState(() {
        syntheticAdult = true;
        tab = 1;
      }),
    ),
    Text(t.syntheticNote, style: Theme.of(context).textTheme.bodySmall),
  ]);
  Widget _adultPage() => switch (tab) {
    0 => _today(),
    1 => _map(),
    2 => _page([_heading(t.track, t.unavailable)]),
    3 => _page([
      _heading(t.learn, t.moveTitle),
      Text(t.idea),
      const SizedBox(height: 12),
      Text(t.answer),
      const SizedBox(height: 12),
      Text(t.source),
      Text(t.unreviewed),
    ]),
    _ => _me(),
  };
  bool get catalogStale =>
      clock.now.difference(DateTime.utc(2026, 12, 18, 23)).inHours > 6;

  Widget _today() => _page([
    _heading(t.today, completed ? t.completed : t.welcome),
    _card([
      Text(t.moveTitle, style: Theme.of(context).textTheme.titleLarge),
      const SizedBox(height: 8),
      Text(t.soloBody),
      const SizedBox(height: 18),
      _button(
        t.complete,
        () => setState(() => completed = true),
        icon: Icons.check_circle_outline,
      ),
    ]),
    const SizedBox(height: 18),
    Text(t.myPlans, style: Theme.of(context).textTheme.titleLarge),
    if (plans.isEmpty) Text(t.noPlans),
    ...plans.values.map(
      (plan) => _card([
        Text(
          events[plan.eventId]?.title ?? plan.eventId,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        if (catalogStale && !plan.cancelled) Text(t.staleCatalog),
        if (plan.cancelled)
          Text(
            t.cancelled,
            style: TextStyle(color: Theme.of(context).colorScheme.error),
          )
        else
          Text(t.saved),
      ]),
    ),
    const SizedBox(height: 16),
    _outline(t.findGroup, () => select(1), icon: Icons.map_outlined),
  ]);
  Widget _map() {
    final visible = browse(
      catalogStale ? <DemoEvent>[] : events.values,
      EventFilter(
        stepFree: stepFree,
        beginner: beginner,
        free: free,
        seated: seated,
      ),
      district,
    );
    final selected = eventId == null ? null : events[eventId];
    if (selected != null) return _eventDetail(selected);
    return _page([
      _heading(t.map, catalogStale ? t.staleCatalog : t.offline),
      DropdownButtonFormField<String>(
        initialValue: district,
        decoration: InputDecoration(
          labelText: t.chooseArea,
          border: const OutlineInputBorder(),
        ),
        items:
            [('all', t.allDistricts), ('harbor', t.harbor), ('north', t.north)]
                .map(
                  (item) =>
                      DropdownMenuItem(value: item.$1, child: Text(item.$2)),
                )
                .toList(),
        onChanged: (value) => setState(() => district = value ?? 'all'),
      ),
      const SizedBox(height: 16),
      Wrap(
        spacing: 6,
        runSpacing: 4,
        children: [
          FilterChip(
            label: Text(t.free),
            selected: free,
            onSelected: (v) => setState(() => free = v),
          ),
          FilterChip(
            label: Text(t.beginner),
            selected: beginner,
            onSelected: (v) => setState(() => beginner = v),
          ),
          FilterChip(
            label: Text(t.stepFree),
            selected: stepFree,
            onSelected: (v) => setState(() => stepFree = v),
          ),
          FilterChip(
            label: Text(t.seated),
            selected: seated,
            onSelected: (v) => setState(() => seated = v),
          ),
        ],
      ),
      const SizedBox(height: 16),
      SegmentedButton<bool>(
        segments: [
          ButtonSegment(
            value: false,
            icon: const Icon(Icons.list),
            label: Text(t.list),
          ),
          ButtonSegment(
            value: true,
            icon: const Icon(Icons.map_outlined),
            label: Text(t.map),
          ),
        ],
        selected: {isMap},
        onSelectionChanged: (value) => setState(() => isMap = value.first),
      ),
      const SizedBox(height: 18),
      if (isMap) ...[
        Text(t.fictionalMap),
        const SizedBox(height: 8),
        DemoMap(
          events: visible,
          onSelect: (id) => setState(() => eventId = id),
        ),
        const SizedBox(height: 16),
      ],
      if (visible.isEmpty) Text(t.noMatches),
      ...visible.map(
        (e) => _card([
          Text(e.title, style: Theme.of(context).textTheme.titleMedium),
          Text('${e.venue} · ${e.host}'),
          Text(_time(e.start)),
          TextButton(
            onPressed: () => setState(() => eventId = e.id),
            child: Text(t.continueLabel),
          ),
        ]),
      ),
      _outline(t.poll, () => _showPoll()),
    ]);
  }

  String _time(DateTime utc) {
    final local = utc.add(const Duration(hours: 7));
    return '${local.day}/${local.month} · ${local.hour.toString().padLeft(2, '0')}:00 WIB';
  }

  Widget _eventDetail(DemoEvent e) => _page([
    TextButton.icon(
      onPressed: () => setState(() => eventId = null),
      icon: const Icon(Icons.arrow_back),
      label: Text(t.map),
    ),
    _heading(e.title, '${e.host} · ${e.venue}'),
    _card([
      Text(t.host),
      Text(_time(e.start)),
      Text(
        e.access == Access.yes
            ? t.accessYes
            : e.access == Access.no
            ? t.accessNo
            : t.accessUnknown,
      ),
      const SizedBox(height: 10),
      Text(t.offline),
      if (e.status == EventStatus.cancelled) Text(t.cancelled),
      if (plans.containsKey(e.id)) Text(t.saved),
    ]),
    const SizedBox(height: 14),
    if (e.status != EventStatus.cancelled)
      _button(t.save, () => save(e), icon: Icons.bookmark_outline),
    _outline(
      t.report,
      () => setState(() => pendingReports.add(e.id)),
      icon: Icons.flag_outlined,
    ),
    if (pendingReports.contains(e.id)) Text(t.reportState),
  ]);
  void _showPoll() => showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    builder: (sheetContext) => StatefulBuilder(
      builder: (context, refresh) {
        void update(VoidCallback action) {
          setState(action);
          refresh(() {});
        }

        final winner = releasedWinner(ballots, 2, closed: pollClosed);
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(t.poll, style: Theme.of(context).textTheme.headlineSmall),
                const SizedBox(height: 12),
                Text(t.pollNote),
                const SizedBox(height: 20),
                if (!pollClosed) ...[
                  for (var i = 0; i < 2; i++)
                    _outline(
                      i == 0 ? 'Saturday 07:00' : 'Sunday 09:00',
                      () => update(() {
                        if (vote != null) ballots.removeAt(ballots.length - 1);
                        vote = i;
                        ballots.add(i);
                      }),
                      icon: vote == i
                          ? Icons.check
                          : Icons.how_to_vote_outlined,
                    ),
                  if (vote != null)
                    _outline(
                      t.withdraw,
                      () => update(() {
                        ballots.removeLast();
                        vote = null;
                      }),
                    ),
                  Text(t.pollHidden),
                  _outline(t.closePoll, () => update(() => pollClosed = true)),
                ] else ...[
                  Text(winner == 0 ? t.pollWinner : t.pollSuppressed),
                  if (winner != null && !published)
                    _button(
                      t.confirmHost,
                      () => update(() {
                        published = true;
                        events['followup'] = DemoEvent(
                          id: 'followup',
                          title: 'Saturday next loop',
                          host: 'Harbor Walk Collective',
                          venue: 'East Gate · Public park',
                          district: 'harbor',
                          start: DateTime.utc(2026, 12, 26),
                          access: Access.yes,
                          x: .30,
                          y: .34,
                        );
                      }),
                    ),
                  if (published) Text(t.published),
                ],
              ],
            ),
          ),
        );
      },
    ),
  );
  Widget _me() => _page([
    _heading(t.me, t.syntheticNote),
    _outline(
      widget.dark ? 'Light / Terang' : 'Dark / Gelap',
      widget.changeTheme,
      icon: Icons.contrast,
    ),
    _outline(t.switchFamily, family, icon: Icons.lock_outline),
    const Divider(),
    Text(t.demoControls, style: Theme.of(context).textTheme.titleLarge),
    _outline(
      t.advance,
      () => setState(() => clock.advance(const Duration(days: 1))),
      icon: Icons.schedule,
    ),
    _outline(t.simulateCancel, cancel, icon: Icons.event_busy_outlined),
    _outline(t.reset, reset, icon: Icons.restart_alt),
    Text('${t.demo} · ${clock.now.toIso8601String()} UTC'),
  ]);
  Widget _help() => _page([
    _heading(t.help, t.helpBody),
    _outline(
      t.continueLabel,
      () => setState(() => helpOpen = false),
      icon: Icons.arrow_back,
    ),
  ]);
}
