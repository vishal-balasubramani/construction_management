import 'package:flutter/material.dart';
import 'engineer_dashboard.dart';
import 'manager_dashboard.dart';
import 'labor_dashboard.dart';
import 'owner_dashboard.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Theme.of(context).colorScheme.primary,
              Theme.of(context).colorScheme.secondary,
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.construction,
                  size: 100,
                  color: Colors.white,
                ),
                const SizedBox(height: 24),
                const Text(
                  'Construction DPR',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const Text(
                  'Management System',
                  style: TextStyle(
                    fontSize: 20,
                    color: Colors.white70,
                  ),
                ),
                const SizedBox(height: 60),
                const Text(
                  'Select Your Role',
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 24),
                _buildRoleButton(
                  context,
                  'Engineer',
                  Icons.engineering,
                  'Review DPRs & manage projects',
                  () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const EngineerDashboard(),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                _buildRoleButton(
                  context,
                  'Manager',
                  Icons.manage_accounts,
                  'Submit DPRs & manage team',
                  () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ManagerDashboard(),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                _buildRoleButton(
                  context,
                  'Labor',
                  Icons.person,
                  'View attendance & wages',
                  () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const LaborDashboard(),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                _buildRoleButton(
                  context,
                  'Owner',
                  Icons.business_center,
                  'Monitor project progress',
                  () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const OwnerDashboard(),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildRoleButton(
    BuildContext context,
    String role,
    IconData icon,
    String description,
    VoidCallback onTap,
  ) {
    return Card(
      elevation: 4,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  icon,
                  size: 32,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      role,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      description,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_ios, size: 20),
            ],
          ),
        ),
      ),
    );
  }
}