import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../constants/colors.dart';
import '../../context/app_state.dart';
import '../../data/services.dart';

class WorkerDashboardScreen extends StatefulWidget {
  const WorkerDashboardScreen({super.key});

  @override
  State<WorkerDashboardScreen> createState() => _WorkerDashboardScreenState();
}

class _WorkerDashboardScreenState extends State<WorkerDashboardScreen> {
  int _currentTab = 0;

  @override
  Widget build(BuildContext context) {
    final List<Widget> screens = [
      _DashboardTab(),
      _JobsTab(),
      _WorkerProfileTab(),
    ];

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: screens[_currentTab],
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildBottomNav() {
    final items = [
      {'icon': Icons.dashboard_outlined, 'activeIcon': Icons.dashboard, 'label': 'Dashboard'},
      {'icon': Icons.work_outline, 'activeIcon': Icons.work, 'label': 'Jobs'},
      {'icon': Icons.person_outline, 'activeIcon': Icons.person, 'label': 'Profile'},
    ];

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.08), blurRadius: 20, offset: const Offset(0, -4))],
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 60,
          child: Row(
            children: List.generate(items.length, (i) {
              final active = _currentTab == i;
              return Expanded(
                child: GestureDetector(
                  onTap: () => setState(() => _currentTab = i),
                  child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                    Icon(active ? items[i]['activeIcon'] as IconData : items[i]['icon'] as IconData,
                      color: active ? AppColors.workerPrimary : AppColors.textTertiary, size: 22),
                    const SizedBox(height: 3),
                    Text(items[i]['label'] as String,
                      style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600,
                        color: active ? AppColors.workerPrimary : AppColors.textTertiary)),
                  ]),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}

class _DashboardTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final user = appState.user;
    final isAvailable = appState.isWorkerAvailable;
    final activeJob = kMockWorkerJobs.firstWhere((j) => j.status == 'active', orElse: () => kMockWorkerJobs.last);
    final newJobs = kMockWorkerJobs.where((j) => j.status == 'new').toList();

    return Column(
      children: [
        // Blue header
        Container(
          color: AppColors.workerPrimary,
          child: SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 14),
              child: Column(
                children: [
                  Row(children: [
                    Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      const Text('Good Morning 🌤', style: TextStyle(fontSize: 12, color: Colors.white70)),
                      const SizedBox(height: 3),
                      Text('${user.name} · Plumber', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Colors.white)),
                    ]),
                    const Spacer(),
                    Container(
                      width: 36, height: 36,
                      decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(18)),
                      child: const Center(child: Icon(Icons.notifications_outlined, color: Colors.white, size: 18)),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      width: 36, height: 36,
                      decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(18)),
                      child: Center(child: Text(
                        user.name.split(' ').map((n) => n[0]).join().substring(0, 2),
                        style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: Colors.white),
                      )),
                    ),
                  ]),
                  const SizedBox(height: 14),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                    decoration: BoxDecoration(color: const Color(0x26FFFFFF), borderRadius: BorderRadius.circular(12)),
                    child: Row(children: [
                      Container(width: 10, height: 10, decoration: BoxDecoration(
                        color: isAvailable ? const Color(0xFF4ade80) : AppColors.textTertiary, shape: BoxShape.circle)),
                      const SizedBox(width: 10),
                      Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        const Text('Current Status', style: TextStyle(fontSize: 11, color: Colors.white70)),
                        const SizedBox(height: 2),
                        Text(isAvailable ? 'Online · Accepting Jobs' : 'Offline · Not Available',
                          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: Colors.white)),
                      ]),
                      const Spacer(),
                      Switch(
                        value: isAvailable,
                        onChanged: (v) => context.read<AppState>().setWorkerAvailable(v),
                        activeThumbColor: const Color(0xFF4ade80),
                        inactiveThumbColor: Colors.white,
                      ),
                    ]),
                  ),
                ],
              ),
            ),
          ),
        ),

        Expanded(
          child: ListView(
            padding: const EdgeInsets.only(bottom: 92),
            children: [
              // Today's overview
              Container(
                margin: const EdgeInsets.all(16),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18),
                  boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 10, offset: const Offset(0, 3))]),
                child: Column(
                  children: [
                    Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                      const Text('Today\'s Overview', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.text)),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(color: AppColors.customerPrimaryLight, borderRadius: BorderRadius.circular(12)),
                        child: const Text('Mon, 24 May', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.customerPrimary)),
                      ),
                    ]),
                    const SizedBox(height: 14),
                    Row(children: [
                      Expanded(child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        decoration: BoxDecoration(color: AppColors.customerPrimaryLight, borderRadius: BorderRadius.circular(10)),
                        child: const Column(children: [
                          Text('₹2,340', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.customerPrimaryDark)),
                          SizedBox(height: 4),
                          Text('Earned', style: TextStyle(fontSize: 11, color: AppColors.textSecondary)),
                        ]),
                      )),
                      Container(width: 1, height: 40, color: AppColors.border, margin: const EdgeInsets.symmetric(horizontal: 8)),
                      const Expanded(child: Column(children: [
                        Text('7', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.text)),
                        SizedBox(height: 4),
                        Text('Jobs Done', style: TextStyle(fontSize: 11, color: AppColors.textSecondary)),
                      ])),
                      Container(width: 1, height: 40, color: AppColors.border, margin: const EdgeInsets.symmetric(horizontal: 8)),
                      const Expanded(child: Column(children: [
                        Text('4.9 ⭐', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.text)),
                        SizedBox(height: 4),
                        Text('Avg Rating', style: TextStyle(fontSize: 11, color: AppColors.textSecondary)),
                      ])),
                    ]),
                  ],
                ),
              ),

              // Monthly stats row
              const Padding(
                padding: EdgeInsets.fromLTRB(16, 0, 16, 12),
                child: Row(children: [
                  Expanded(child: _MonthlyCard(emoji: '📋', value: '42', label: 'Jobs This Month', growth: '+12% vs last month')),
                  SizedBox(width: 10),
                  Expanded(child: _MonthlyCard(emoji: '💎', value: '₹18.4K', label: 'Monthly Earnings', growth: '+8% vs last month')),
                ]),
              ),

              // Verification status
              Container(
                margin: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16),
                  boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 8, offset: const Offset(0, 2))]),
                child: Row(children: [
                  Container(
                    width: 42, height: 42,
                    decoration: BoxDecoration(color: const Color(0xFFdcfce7), borderRadius: BorderRadius.circular(12)),
                    child: const Icon(Icons.verified_outlined, color: AppColors.customerPrimary, size: 22),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text('Verification Complete', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.text)),
                      SizedBox(height: 4),
                      Text('Your documents are approved', style: TextStyle(fontSize: 11, color: AppColors.textSecondary)),
                    ]),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(color: AppColors.customerPrimaryLight, borderRadius: BorderRadius.circular(10)),
                    child: const Text('View', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.customerPrimaryDark)),
                  ),
                ]),
              ),

              // Wallet snapshot
              Container(
                margin: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16),
                  boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 8, offset: const Offset(0, 2))]),
                child: Row(children: [
                  Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    const Text('Wallet Balance', style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                    const SizedBox(height: 6),
                    const Text('₹ 6,420', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: AppColors.text)),
                    const SizedBox(height: 8),
                    Text('Next payout in 2 days', style: TextStyle(fontSize: 11, color: AppColors.textSecondary.withValues(alpha: 0.9))),
                  ])),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(color: AppColors.workerPrimary, borderRadius: BorderRadius.circular(10)),
                    child: const Text('Withdraw', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: Colors.white)),
                  ),
                ]),
              ),

              // Active job
              if (activeJob.status == 'active')
                Container(
                  margin: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: const Border(left: BorderSide(color: AppColors.customerPrimary, width: 3)),
                    boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 8, offset: const Offset(0, 2))],
                  ),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(color: const Color(0xFFdcfce7), borderRadius: BorderRadius.circular(20)),
                      child: const Row(mainAxisSize: MainAxisSize.min, children: [
                        CircleAvatar(radius: 3.5, backgroundColor: AppColors.customerPrimary),
                        SizedBox(width: 6),
                        Text('In Progress', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: AppColors.customerPrimaryDark)),
                      ]),
                    ),
                    const SizedBox(height: 8),
                    Text(activeJob.service, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700, color: AppColors.text)),
                    const SizedBox(height: 10),
                    Row(children: [const Icon(Icons.person_outline, size: 13, color: AppColors.textSecondary), const SizedBox(width: 6),
                      Text(activeJob.customerName, style: const TextStyle(fontSize: 13, color: AppColors.textSecondary))]),
                    const SizedBox(height: 6),
                    Row(children: [const Icon(Icons.location_on_outlined, size: 13, color: AppColors.textSecondary), const SizedBox(width: 6),
                      Text(activeJob.address, style: const TextStyle(fontSize: 13, color: AppColors.textSecondary))]),
                    const SizedBox(height: 12),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 11),
                      decoration: BoxDecoration(color: AppColors.customerPrimary, borderRadius: BorderRadius.circular(12)),
                      child: const Text('Mark as Complete', textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: Colors.white)),
                    ),
                  ]),
                ),

              // New job requests
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(children: [
                      const Text('New Job Requests', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.text)),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                        decoration: BoxDecoration(color: const Color(0xFFfef3c7), borderRadius: BorderRadius.circular(20)),
                        child: Text('${newJobs.length} New', style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: Color(0xFF92400e))),
                      ),
                    ]),
                    const SizedBox(height: 12),
                    ...newJobs.map((job) => _JobRequestCard(job: job)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _MonthlyCard extends StatelessWidget {
  final String emoji, value, label, growth;
  const _MonthlyCard({required this.emoji, required this.value, required this.label, required this.growth});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 8, offset: const Offset(0, 2))]),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(emoji, style: const TextStyle(fontSize: 20)),
        const SizedBox(height: 6),
        Text(value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.text)),
        const SizedBox(height: 2),
        Text(label, style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
        const SizedBox(height: 4),
        Text(growth, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: AppColors.customerPrimary)),
      ]),
    );
  }
}

class _JobRequestCard extends StatelessWidget {
  final WorkerJob job;
  const _JobRequestCard({required this.job});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 8, offset: const Offset(0, 2))]),
      child: Column(children: [
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(job.service, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.text)),
            const SizedBox(height: 5),
            Row(children: [const Icon(Icons.person_outline, size: 12, color: AppColors.textSecondary), const SizedBox(width: 5),
              Text(job.customerName, style: const TextStyle(fontSize: 12, color: AppColors.textSecondary))]),
            const SizedBox(height: 4),
            Row(children: [const Icon(Icons.location_on_outlined, size: 12, color: AppColors.textSecondary), const SizedBox(width: 5),
              Text(job.address, style: const TextStyle(fontSize: 12, color: AppColors.textSecondary))]),
          ])),
          Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
            Text('₹${job.price}', style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700, color: AppColors.text)),
            const SizedBox(height: 5),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(color: AppColors.workerPrimaryLight, borderRadius: BorderRadius.circular(10)),
              child: Text(job.distance, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: AppColors.workerPrimary)),
            ),
          ]),
        ]),
        const SizedBox(height: 12),
        Row(children: [
          Expanded(child: Container(
            padding: const EdgeInsets.symmetric(vertical: 10),
            decoration: BoxDecoration(border: Border.all(color: AppColors.border), borderRadius: BorderRadius.circular(10)),
            child: const Text('Decline', textAlign: TextAlign.center, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.textSecondary)),
          )),
          const SizedBox(width: 10),
          Expanded(child: Container(
            padding: const EdgeInsets.symmetric(vertical: 10),
            decoration: BoxDecoration(color: AppColors.workerPrimary, borderRadius: BorderRadius.circular(10)),
            child: const Text('Accept', textAlign: TextAlign.center, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: Colors.white)),
          )),
        ]),
      ]),
    );
  }
}

class _JobsTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final history = kMockWorkerJobs.where((j) => j.status != 'new').toList();
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text('Job History', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.text)),
        const SizedBox(height: 12),
        ...history.map((job) => Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16),
            boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 8, offset: const Offset(0, 2))]),
          child: Row(
            children: [
              Container(
                width: 44, height: 44,
                decoration: BoxDecoration(color: AppColors.workerPrimaryLight, borderRadius: BorderRadius.circular(12)),
                child: const Icon(Icons.work_outline, color: AppColors.workerPrimary),
              ),
              const SizedBox(width: 12),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(job.service, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.text)),
                const SizedBox(height: 4),
                Text('${job.customerName} · ${job.time}', style: const TextStyle(fontSize: 11, color: AppColors.textSecondary)),
                const SizedBox(height: 4),
                Text(job.address, style: const TextStyle(fontSize: 11, color: AppColors.textSecondary)),
              ])),
              Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                Text('₹${job.price}', style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.text)),
                const SizedBox(height: 6),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(color: const Color(0xFFf3f4f6), borderRadius: BorderRadius.circular(10)),
                  child: Text(job.status == 'active' ? 'In progress' : 'Completed',
                    style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: AppColors.textSecondary)),
                ),
              ]),
            ],
          ),
        )),
      ],
    );
  }
}

class _WorkerProfileTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return const Center(child: Text('Worker Profile — coming soon', style: TextStyle(color: AppColors.textSecondary)));
  }
}
