import 'package:flutter/material.dart';
import '../models/mock_data.dart';

class LaborDashboard extends StatefulWidget {
  const LaborDashboard({Key? key}) : super(key: key);

  @override
  State<LaborDashboard> createState() => _LaborDashboardState();
}

class _LaborDashboardState extends State<LaborDashboard> {
  bool hasMarkedAttendanceToday = false;

  @override
  Widget build(BuildContext context) {
    final worker = MockData.workers[0]; // Current logged-in worker
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Labor Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildWelcomeCard(context, worker),
            const SizedBox(height: 24),
            // Attendance marking card - PROMINENT
            if (!hasMarkedAttendanceToday) _buildMarkAttendanceCard(context),
            if (hasMarkedAttendanceToday) _buildAttendanceMarkedCard(context),
            const SizedBox(height: 24),
            _buildWeeklySummary(context),
            const SizedBox(height: 24),
            const Text(
              "This Week\\'s Attendance",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            _buildAttendanceCard(context),
            const SizedBox(height: 24),
            const Text(
              'Wage Details',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            _buildWageCard(context, worker),
            const SizedBox(height: 24),
            const Text(
              'Recent Payments',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            ...MockData.weeklyPayments.take(3).map((payment) => 
              _buildPaymentCard(context, payment)
            ),
            const SizedBox(height: 24),
            const Text(
              'Project Information',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            _buildProjectInfoCard(context),
          ],
        ),
      ),
    );
  }

  Widget _buildWelcomeCard(BuildContext context, Map<String, dynamic> worker) {
    return Card(
      color: Theme.of(context).colorScheme.primary,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            CircleAvatar(
              radius: 35,
              backgroundColor: Colors.white,
              child: Text(
                worker['name'][0],
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Welcome,',
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                  Text(
                    worker['name'],
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    '${worker['role']} • ₹${worker['rate']}/day',
                    style: const TextStyle(color: Colors.white70, fontSize: 13),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.green,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Text(
                      'ACTIVE',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMarkAttendanceCard(BuildContext context) {
    return Card(
      color: Colors.green.withOpacity(0.1),
      elevation: 4,
      child: InkWell(
        onTap: () => _showMarkAttendanceDialog(context),
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.green.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Icon(
                  Icons.location_on,
                  size: 40,
                  color: Colors.green,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Mark Today\\'s Attendance",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Tap to check-in with GPS verification',
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey[700],
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_ios, color: Colors.green),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAttendanceMarkedCard(BuildContext context) {
    return Card(
      color: Colors.blue.withOpacity(0.1),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blue.withOpacity(0.2),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Icon(
                Icons.check_circle,
                size: 40,
                color: Colors.blue,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Attendance Marked',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Checked in at 8:30 AM • Location verified ✓',
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.grey[700],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWeeklySummary(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _buildSummaryCard(
            context,
            'Days Worked',
            '6',
            Icons.calendar_today,
            Colors.blue,
            'This Week',
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildSummaryCard(
            context,
            'Earned',
            '₹4,800',
            Icons.currency_rupee,
            Colors.green,
            'This Week',
          ),
        ),
      ],
    );
  }

  Widget _buildSummaryCard(
    BuildContext context,
    String label,
    String value,
    IconData icon,
    Color color,
    String subtitle,
  ) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color, size: 28),
            const SizedBox(height: 12),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 4),
            Text(
              value,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: TextStyle(
                fontSize: 11,
                color: Colors.grey[500],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAttendanceCard(BuildContext context) {
    final daysOfWeek = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'];
    final attendance = [true, true, false, true, true, true];
    
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Week 1, Jan 2026',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  '6/6 Days',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.green,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: List.generate(6, (index) {
                final isPresent = attendance[index];
                return Column(
                  children: [
                    Text(
                      daysOfWeek[index],
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: isPresent 
                            ? Colors.green.withOpacity(0.2) 
                            : Colors.red.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: isPresent ? Colors.green : Colors.red,
                          width: 2,
                        ),
                      ),
                      child: Icon(
                        isPresent ? Icons.check : Icons.close,
                        color: isPresent ? Colors.green : Colors.red,
                        size: 20,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      isPresent ? 'Present' : 'Absent',
                      style: TextStyle(
                        fontSize: 10,
                        color: isPresent ? Colors.green : Colors.red,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                );
              }),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWageCard(BuildContext context, Map<String, dynamic> worker) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Current Week Wages',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            _buildWageRow('Daily Rate', '₹${worker['rate']}'),
            const SizedBox(height: 12),
            _buildWageRow('Days Worked', '6 days'),
            const SizedBox(height: 12),
            _buildWageRow('Gross Amount', '₹4,800', isBold: true),
            const Divider(height: 24),
            _buildWageRow('Deductions', '- ₹300', isRed: true),
            _buildWageRowSmall('(Advance taken)', ''),
            const Divider(height: 24),
            _buildWageRow('Net Payable', '₹4,500', isGreen: true, isBold: true, isLarge: true),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.orange.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  const Icon(Icons.pending, color: Colors.orange, size: 20),
                  const SizedBox(width: 8),
                  const Expanded(
                    child: Text(
                      'Pending Manager Approval',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWageRow(String label, String value, {
    bool isBold = false,
    bool isLarge = false,
    bool isGreen = false,
    bool isRed = false,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: isLarge ? 16 : 14,
            fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            color: Colors.grey[700],
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: isLarge ? 20 : 14,
            fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            color: isGreen ? Colors.green : (isRed ? Colors.red : Colors.black),
          ),
        ),
      ],
    );
  }

  Widget _buildWageRowSmall(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            color: Colors.grey[500],
            fontStyle: FontStyle.italic,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 11,
            color: Colors.grey[500],
          ),
        ),
      ],
    );
  }

  Widget _buildPaymentCard(BuildContext context, Map<String, dynamic> payment) {
    final isPaid = payment['status'] == 'PAID';
    final statusColor = isPaid ? Colors.green : 
                       payment['status'] == 'APPROVED' ? Colors.blue : Colors.orange;
    
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: statusColor.withOpacity(0.2),
          child: Icon(
            isPaid ? Icons.check_circle : Icons.pending,
            color: statusColor,
          ),
        ),
        title: Text(
          'Week ${payment['weekNumber']}, ${payment['year']}',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Text('Gross: ₹${payment['grossAmount']} • Net: ₹${payment['netAmount']}'),
            if (payment['deductions'] > 0) ...[
              const SizedBox(height: 2),
              Text(
                'Deductions: ₹${payment['deductions']}',
                style: TextStyle(fontSize: 11, color: Colors.red[700]),
              ),
            ],
          ],
        ),
        trailing: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            color: statusColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: statusColor.withOpacity(0.3)),
          ),
          child: Text(
            payment['status'],
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.bold,
              color: statusColor,
            ),
          ),
        ),
        isThreeLine: true,
      ),
    );
  }

  Widget _buildProjectInfoCard(BuildContext context) {
    final project = MockData.projects[0];
    
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.construction,
                  color: Theme.of(context).colorScheme.primary,
                  size: 24,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        project['name'],
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Icon(Icons.location_on, size: 14, color: Colors.grey[600]),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              project['location'],
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey[600],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            const Divider(),
            const SizedBox(height: 12),
            _buildProjectInfoRow(Icons.person, 'Manager', project['manager']),
            const SizedBox(height: 8),
            _buildProjectInfoRow(Icons.people, 'Team Size', '12 Workers'),
            const SizedBox(height: 8),
            _buildProjectInfoRow(Icons.calendar_today, 'Days Remaining', '${project['daysLeft']} days'),
            const SizedBox(height: 8),
            _buildProjectInfoRow(Icons.trending_up, 'Progress', '${project['progress']}%'),
          ],
        ),
      ),
    );
  }

  Widget _buildProjectInfoRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, size: 16, color: Colors.grey[600]),
        const SizedBox(width: 8),
        Text(
          '$label:',
          style: TextStyle(
            fontSize: 13,
            color: Colors.grey[600],
          ),
        ),
        const SizedBox(width: 8),
        Text(
          value,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  void _showMarkAttendanceDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => _AttendanceMarkingDialog(
        onMarked: () {
          setState(() {
            hasMarkedAttendanceToday = true;
          });
        },
      ),
    );
  }
}

class _AttendanceMarkingDialog extends StatefulWidget {
  final VoidCallback onMarked;

  const _AttendanceMarkingDialog({required this.onMarked});

  @override
  State<_AttendanceMarkingDialog> createState() => _AttendanceMarkingDialogState();
}

class _AttendanceMarkingDialogState extends State<_AttendanceMarkingDialog> {
  bool isLocating = true;
  bool locationVerified = false;
  String locationStatus = 'Fetching GPS location...';
  double? latitude;
  double? longitude;

  @override
  void initState() {
    super.initState();
    _simulateLocationFetch();
  }

  Future<void> _simulateLocationFetch() async {
    // Simulate GPS fetch
    await Future.delayed(const Duration(seconds: 2));
    
    // Mock location data
    setState(() {
      latitude = 13.0827;  // Chennai Metro Tower location (mock)
      longitude = 80.2707;
      isLocating = false;
    });

    // Simulate geofence verification
    await Future.delayed(const Duration(milliseconds: 500));
    
    setState(() {
      locationVerified = true;
      locationStatus = 'Location verified - You are at the site';
    });
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Row(
        children: [
          Icon(
            isLocating ? Icons.gps_fixed : 
            locationVerified ? Icons.check_circle : Icons.location_on,
            color: isLocating ? Colors.blue : 
                   locationVerified ? Colors.green : Colors.orange,
          ),
          const SizedBox(width: 12),
          const Text('Mark Attendance'),
        ],
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (isLocating) ...[
            const Center(
              child: CircularProgressIndicator(),
            ),
            const SizedBox(height: 16),
            Center(
              child: Text(
                locationStatus,
                style: TextStyle(color: Colors.grey[600]),
              ),
            ),
          ] else ...[
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: locationVerified 
                    ? Colors.green.withOpacity(0.1) 
                    : Colors.orange.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Icon(
                        locationVerified ? Icons.verified : Icons.warning,
                        color: locationVerified ? Colors.green : Colors.orange,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          locationStatus,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: locationVerified ? Colors.green : Colors.orange,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const Divider(),
                  const SizedBox(height: 8),
                  _buildLocationInfo('Latitude', latitude?.toStringAsFixed(6) ?? ''),
                  const SizedBox(height: 6),
                  _buildLocationInfo('Longitude', longitude?.toStringAsFixed(6) ?? ''),
                  const SizedBox(height: 6),
                  _buildLocationInfo('Time', '8:30 AM'),
                  const SizedBox(height: 6),
                  _buildLocationInfo('Distance from Site', '12 meters'),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.blue.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  const Icon(Icons.info, size: 18, color: Colors.blue),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Your location is verified within site geofence (50m radius)',
                      style: TextStyle(fontSize: 11, color: Colors.grey[700]),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
      actions: [
        if (!isLocating) ...[
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: locationVerified ? () {
              widget.onMarked();
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('✅ Attendance marked successfully!'),
                  backgroundColor: Colors.green,
                ),
              );
            } : null,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green,
              foregroundColor: Colors.white,
            ),
            child: const Text('Mark Present'),
          ),
        ],
      ],
    );
  }

  Widget _buildLocationInfo(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(fontSize: 12, color: Colors.grey[600]),
        ),
        Text(
          value,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}