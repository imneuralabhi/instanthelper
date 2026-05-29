import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import '../data/dummy_data.dart';
import '../models/worker_model.dart';
import '../services/supabase_service.dart';
import '../widgets/scale_on_press.dart';

class TrackingScreen extends StatefulWidget {
  final dynamic booking;

  const TrackingScreen({super.key, required this.booking});

  @override
  State<TrackingScreen> createState() => _TrackingScreenState();
}

class _TrackingScreenState extends State<TrackingScreen> {
  int _currentStep = 0;
  String _currentStatus = 'pending';
  Worker? _assignedWorker;
  RealtimeChannel? _channel;

  List<_TrackingStep> get _steps {
    final workerName = _assignedWorker?.name ?? 'Professional';
    return [
      _TrackingStep(
        title: 'Booking Confirmed',
        subtitle: 'Your booking is confirmed',
        icon: Icons.check_circle,
      ),
      _TrackingStep(
        title: 'Professional Assigned',
        subtitle: _assignedWorker != null ? '$workerName assigned' : 'Assigning professional...',
        icon: Icons.person,
      ),
      _TrackingStep(
        title: 'On the Way',
        subtitle: _assignedWorker != null ? '$workerName is on the way' : 'Pro is on the way',
        icon: Icons.directions_bike,
      ),
      _TrackingStep(
        title: 'Arrived',
        subtitle: _assignedWorker != null ? '$workerName has arrived' : 'Professional has arrived',
        icon: Icons.location_on,
      ),
      _TrackingStep(
        title: 'Service Complete',
        subtitle: 'Rate your experience',
        icon: Icons.star,
      ),
    ];
  }

  @override
  void initState() {
    super.initState();
    _currentStatus = widget.booking.status;
    _currentStep = _getStepIndex(_currentStatus);
    _initSupabaseTracking();
  }

  int _getStepIndex(String status) {
    final s = status.toUpperCase();
    if (s == 'PENDING' || s == 'REQUESTED') return 0;
    if (s == 'ASSIGNED' || s == 'ACCEPTED') return 1;
    if (s == 'ARRIVING' || s == 'ON_THE_WAY') return 2;
    if (s == 'STARTED' || s == 'IN_PROGRESS' || s == 'ARRIVED') return 3;
    if (s == 'COMPLETED') return 4;
    return 0; // default/fallback
  }

  Future<void> _initSupabaseTracking() async {
    final uuidRegex = RegExp(
        r'^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$');
    if (!uuidRegex.hasMatch(widget.booking.id.toString())) {
      // Fallback/dummy booking: no database calls
      return;
    }

    // 1. Fetch initial booking state to get latest status and workerId
    final booking = await SupabaseService.fetchBookingById(widget.booking.id.toString());
    if (booking != null) {
      if (mounted) {
        setState(() {
          _currentStatus = booking.status;
          _currentStep = _getStepIndex(_currentStatus);
        });
      }
      if (booking.workerId != null) {
        _loadWorker(booking.workerId!);
      }
    }

    // 2. Setup Realtime subscription
    try {
      _channel = Supabase.instance.client
          .channel('public:bookings:id=eq.${widget.booking.id}')
          .onPostgresChanges(
            event: PostgresChangeEvent.all,
            schema: 'public',
            table: 'bookings',
            filter: PostgresChangeFilter(
              type: PostgresChangeFilterType.eq,
              column: 'id',
              value: widget.booking.id,
            ),
            callback: (payload) {
              final newRecord = payload.newRecord;
              if (newRecord != null) {
                final newStatus = newRecord['status'] as String? ?? 'pending';
                final newWorkerId = newRecord['worker_id'] as String?;

                if (mounted) {
                  setState(() {
                    _currentStatus = newStatus;
                    _currentStep = _getStepIndex(_currentStatus);
                  });
                }

                if (newWorkerId != null && (_assignedWorker == null || _assignedWorker!.id != newWorkerId)) {
                  _loadWorker(newWorkerId);
                }
              }
            },
          )
          .subscribe();
    } catch (e) {
      debugPrint('Realtime subscription error: $e');
    }
  }

  Future<void> _loadWorker(String workerId) async {
    final worker = await SupabaseService.fetchWorkerById(workerId);
    if (worker != null && mounted) {
      setState(() {
        _assignedWorker = worker;
      });
    }
  }

  @override
  void dispose() {
    if (_channel != null) {
      try {
        Supabase.instance.client.removeChannel(_channel!);
      } catch (e) {
        debugPrint('Error removing channel: $e');
      }
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF8F3),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1C1C1C),
        title: const Text('Track Professional'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildProCard(),
            const SizedBox(height: 16),
            _buildTrackingStepper(),
            const SizedBox(height: 16),
            _buildMapPlaceholder(),
            const SizedBox(height: 16),
            _buildETACard(),
          ],
        ),
      ),
    );
  }

  Widget _buildProCard() {
    final workerName = _assignedWorker?.name ?? 'Assigning Pro...';
    final initial = workerName.isNotEmpty ? workerName[0].toUpperCase() : '?';
    final workerRating = _assignedWorker?.rating ?? 4.9;
    final workerPhone = _assignedWorker?.phone ?? '';

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: Colors.black.withOpacity(0.04),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 15,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 28,
            backgroundImage: _assignedWorker?.avatarUrl.isNotEmpty == true
                ? NetworkImage(_assignedWorker!.avatarUrl)
                : null,
            backgroundColor: const Color(0xFFE8470A),
            child: _assignedWorker?.avatarUrl.isNotEmpty == true
                ? null
                : Text(
                    initial,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  workerName,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                Text(
                  _assignedWorker?.category ?? 'Professional',
                  style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
                ),
                Row(
                  children: [
                    const Icon(Icons.star, color: Color(0xFFFBBF24), size: 16),
                    const SizedBox(width: 4),
                    Text(
                      '${workerRating.toStringAsFixed(1)} • ${_assignedWorker != null ? "Active" : "240 jobs"}',
                      style: const TextStyle(fontSize: 12),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Row(
            children: [
              ScaleOnPress(
                onTap: () async {
                  if (workerPhone.isNotEmpty) {
                    final uri = Uri(scheme: 'tel', path: workerPhone);
                    if (await canLaunchUrl(uri)) {
                      await launchUrl(uri);
                    }
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Calling $workerName...')),
                    );
                  }
                },
                child: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE8470A).withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.call,
                    color: Color(0xFFE8470A),
                    size: 22,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              ScaleOnPress(
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Opening chat...')),
                  );
                },
                child: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE8470A).withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.message,
                    color: Color(0xFFE8470A),
                    size: 22,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTrackingStepper() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: Colors.black.withOpacity(0.04),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 15,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Live Status',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          ...List.generate(_steps.length, (index) {
            final step = _steps[index];
            final isCompleted = index <= _currentStep;
            final isCurrent = index == _currentStep;

            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  children: [
                    Container(
                      width: 28,
                      height: 28,
                      decoration: BoxDecoration(
                        color: isCompleted
                            ? const Color(0xFFE8470A)
                            : Colors.grey.shade300,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        step.icon,
                        color: Colors.white,
                        size: 16,
                      ),
                    ),
                    if (index < _steps.length - 1)
                      Container(
                        width: 2,
                        height: 40,
                        color: index < _currentStep
                            ? const Color(0xFFE8470A)
                            : Colors.grey.shade300,
                      ),
                  ],
                ),
                const SizedBox(width: 12),
                Padding(
                  padding: const EdgeInsets.only(bottom: 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        step.title,
                        style: TextStyle(
                          fontWeight: isCurrent ? FontWeight.bold : FontWeight.w500,
                          fontSize: 14,
                        ),
                      ),
                      Text(
                        step.subtitle,
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          }),
        ],
      ),
    );
  }

  Widget _buildMapPlaceholder() {
    return Container(
      height: 160,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: Colors.black.withOpacity(0.04),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 15,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.map,
              size: 48,
              color: Colors.grey.shade400,
            ),
            const SizedBox(height: 8),
            Text(
              'Live map coming soon',
              style: TextStyle(color: Colors.grey.shade500),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildETACard() {
    final String etaText;
    if (_currentStep == 0) {
      etaText = 'Awaiting Confirmation';
    } else if (_currentStep == 1) {
      etaText = 'Preparing';
    } else if (_currentStep == 2) {
      etaText = '~15 minutes';
    } else if (_currentStep == 3) {
      etaText = 'Arrived / In Progress';
    } else {
      etaText = 'Completed';
    }

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFFE8470A),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFE8470A).withOpacity(0.25),
            blurRadius: 15,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          const Icon(
            Icons.access_time,
            color: Colors.white,
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Estimated Arrival',
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 12,
                ),
              ),
              Text(
                etaText,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _TrackingStep {
  final String title;
  final String subtitle;
  final IconData icon;

  _TrackingStep({
    required this.title,
    required this.subtitle,
    required this.icon,
  });
}