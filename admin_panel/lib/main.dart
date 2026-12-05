import 'package:material_ui/material_ui.dart';
import 'package:squarecircle/squarecircle.dart';

void main() => runApp(const SquareCircleAdminApp());

final class _AdminUser {
  const _AdminUser({
    required this.name,
    required this.email,
    required this.role,
    required this.status,
  });

  final String name;
  final String email;
  final String role;
  final String status;
}

class SquareCircleAdminApp extends StatefulWidget {
  const SquareCircleAdminApp({super.key});

  @override
  State<SquareCircleAdminApp> createState() => _SquareCircleAdminAppState();
}

class _SquareCircleAdminAppState extends State<SquareCircleAdminApp> {
  bool _isDark = false;
  int _navIndex = 0;

  final List<_AdminUser> _users = [
    const _AdminUser(
      name: 'Aarav Sharma',
      email: 'aarav@coderscircle.dev',
      role: 'Admin',
      status: 'Active',
    ),
    const _AdminUser(
      name: 'Maya Lin',
      email: 'maya@coderscircle.dev',
      role: 'Editor',
      status: 'Active',
    ),
    const _AdminUser(
      name: 'Daniel Brooks',
      email: 'daniel@coderscircle.dev',
      role: 'Viewer',
      status: 'Invited',
    ),
    const _AdminUser(
      name: 'Sofia Patel',
      email: 'sofia@coderscircle.dev',
      role: 'Manager',
      status: 'Active',
    ),
  ];

  static const _navItems = [
    ScNavItem(label: 'Dashboard', icon: ScIcon(name: 'home')),
    ScNavItem(label: 'Users & Roles', icon: ScIcon(name: 'user')),
    ScNavItem(label: 'Add User', icon: ScIcon(name: 'add')),
    ScNavItem(label: 'Settings', icon: ScIcon(name: 'settings')),
  ];

  @override
  Widget build(BuildContext context) {
    final scTheme = _isDark ? ScThemeData.dark() : ScThemeData.light();

    return MaterialApp(
      title: 'Square Circle Admin',
      debugShowCheckedModeBanner: false,
      theme: scTheme.toMaterialTheme(),
      home: ScTheme(
        data: scTheme,
        child: Builder(
          builder: (context) => ScDashboard(
            title: _navItems[_navIndex].label,
            brand: Row(
              children: [
                const ScAvatar(initials: 'SC', size: 32, isSquircle: true),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'SC Admin',
                    style: ScTheme.of(context).typography.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            items: _navItems,
            currentIndex: _navIndex,
            onSelect: (i) => setState(() => _navIndex = i),
            actions: [
              ScCircleIconButton(
                tooltip: 'Notifications',
                size: 40,
                icon: const ScIcon(name: 'bell', size: 18),
                onPressed: () => ScToast.show(
                  context,
                  message: 'All systems operational — 0 alerts',
                  type: ScToastType.info,
                ),
              ),
              ScCircleIconButton(
                tooltip: 'Toggle theme',
                size: 40,
                icon: ScIcon(name: _isDark ? 'sun' : 'moon', size: 18),
                onPressed: () => setState(() => _isDark = !_isDark),
              ),
            ],
            body: switch (_navIndex) {
              0 => _DashboardOverview(userCount: _users.length),
              1 => _UsersView(users: _users),
              2 => _CreateUserView(
                  onCreate: (user) {
                    setState(() {
                      _users.insert(0, user);
                      _navIndex = 1;
                    });
                    ScToast.show(
                      context,
                      message: 'Added ${user.name} (${user.role})',
                      type: ScToastType.success,
                    );
                  },
                ),
              _ => _SettingsView(
                  isDark: _isDark,
                  onToggleTheme: () => setState(() => _isDark = !_isDark),
                ),
            },
          ),
        ),
      ),
    );
  }
}

class _DashboardOverview extends StatelessWidget {
  const _DashboardOverview({required this.userCount});

  final int userCount;

  @override
  Widget build(BuildContext context) {
    final theme = ScTheme.of(context);
    const barValues = [0.45, 0.72, 0.58, 0.90, 0.66, 0.84, 0.95];
    const barDays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

    return SingleChildScrollView(
      padding: const EdgeInsets.all(ScSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ScAdaptiveMasonryGrid(
            children: [
              const ScCard(
                meta: 'REVENUE',
                title: '\$48,920',
                body: '+14.2% vs last month',
              ),
              ScCard(
                meta: 'ACTIVE USERS',
                title: '$userCount',
                body: 'Team & role accounts',
              ),
              const ScCard(
                meta: 'CONVERSION',
                title: '4.86%',
                body: '+0.6% this week',
              ),
              const ScCard(
                meta: 'UPTIME',
                title: '99.98%',
                body: 'All regions healthy',
              ),
            ],
          ),
          const SizedBox(height: ScSpacing.md),
          ScCard(
            meta: 'WEEKLY TRAFFIC',
            title: 'Active Sessions',
            child: SizedBox(
              height: 160,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  for (var i = 0; i < barValues.length; i++)
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 6),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Expanded(
                              child: Align(
                                alignment: Alignment.bottomCenter,
                                child: FractionallySizedBox(
                                  heightFactor: barValues[i],
                                  widthFactor: 0.7,
                                  child: DecoratedBox(
                                    decoration: ShapeDecoration(
                                      color: i == barValues.length - 1
                                          ? theme.colors.accent
                                          : theme.colors.surfaceMuted,
                                      shape: ScGeometry.squircle(radius: 10),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(barDays[i], style: theme.typography.meta),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _UsersView extends StatelessWidget {
  const _UsersView({required this.users});

  final List<_AdminUser> users;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(ScSpacing.md),
      child: ScDataTable<_AdminUser>(
        columns: [
          ScDataColumn(
            label: 'User',
            flex: 2,
            cellBuilder: (_, u) => Row(
              children: [
                ScAvatar(
                  initials: u.name.split(' ').map((e) => e[0]).take(2).join(),
                  size: 30,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    u.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
          ScDataColumn(
            label: 'Email',
            flex: 2,
            cellBuilder: (_, u) => Text(
              u.email,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          ScDataColumn(
            label: 'Role',
            cellBuilder: (_, u) => ScBadge(label: u.role),
          ),
          ScDataColumn(
            label: 'Status',
            numeric: true,
            cellBuilder: (_, u) => ScBadge(label: u.status),
          ),
        ],
        rows: users,
        searchMatcher: (u, q) =>
            u.name.toLowerCase().contains(q) ||
            u.email.toLowerCase().contains(q) ||
            u.role.toLowerCase().contains(q),
        onRowTap: (u) => showScBottomSheet<void>(
          context: context,
          title: u.name,
          builder: (_) => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Email: ${u.email}'),
              const SizedBox(height: 6),
              Text('Role: ${u.role} • Status: ${u.status}'),
            ],
          ),
        ),
      ),
    );
  }
}

class _CreateUserView extends StatefulWidget {
  const _CreateUserView({required this.onCreate});

  final ValueChanged<_AdminUser> onCreate;

  @override
  State<_CreateUserView> createState() => _CreateUserViewState();
}

class _CreateUserViewState extends State<_CreateUserView> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _roleCtrl = TextEditingController(text: 'Editor');

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _roleCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(ScSpacing.md),
      child: ScCard(
        title: 'Create Team Member',
        child: ScForm(
          formKey: _formKey,
          submitLabel: 'Create User',
          onSubmit: () {
            widget.onCreate(
              _AdminUser(
                name: _nameCtrl.text.trim(),
                email: _emailCtrl.text.trim(),
                role: _roleCtrl.text.trim().isEmpty
                    ? 'Viewer'
                    : _roleCtrl.text.trim(),
                status: 'Active',
              ),
            );
          },
          fields: [
            ScFormField(
              label: 'Full Name',
              hintText: 'Jane Doe',
              controller: _nameCtrl,
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? 'Name is required' : null,
            ),
            ScFormField(
              label: 'Email Address',
              hintText: 'jane@coderscircle.dev',
              controller: _emailCtrl,
              keyboardType: TextInputType.emailAddress,
              validator: (v) => (v == null || !v.contains('@'))
                  ? 'Valid email required'
                  : null,
            ),
            ScFormField(
              label: 'Role',
              hintText: 'Admin / Editor / Viewer',
              controller: _roleCtrl,
            ),
          ],
        ),
      ),
    );
  }
}

class _SettingsView extends StatelessWidget {
  const _SettingsView({
    required this.isDark,
    required this.onToggleTheme,
  });

  final bool isDark;
  final VoidCallback onToggleTheme;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(ScSpacing.md),
      child: ScCard(
        title: 'Workspace Settings',
        body: 'Customize theme appearance and workspace defaults.',
        child: ScButton(
          label: isDark ? 'Switch to Default Light' : 'Switch to Default Dark',
          leading: ScIcon(name: isDark ? 'sun' : 'moon', size: 16),
          onPressed: onToggleTheme,
        ),
      ),
    );
  }
}
