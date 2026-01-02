class MockData {
  static final List<Map<String, dynamic>> projects = [
    {
      'name': 'Chennai Metro Tower - Phase 2',
      'location': 'Velachery, Chennai',
      'progress': 68,
      'budgetUsed': 72,
      'daysLeft': 45,
      'risk': 'Low',
      'manager': 'Arun Kumar',
      'expectedCost': 3500000,
      'currentCost': 2520000,
    },
    {
      'name': 'Coimbatore IT Park',
      'location': 'Saravanampatti, Coimbatore',
      'progress': 42,
      'budgetUsed': 95,
      'daysLeft': 22,
      'risk': 'High',
      'manager': 'Priya Sharma',
      'expectedCost': 5200000,
      'currentCost': 4940000,
    },
    {
      'name': 'Madurai Residential Complex',
      'location': 'KK Nagar, Madurai',
      'progress': 85,
      'budgetUsed': 88,
      'daysLeft': 18,
      'risk': 'Medium',
      'manager': 'Vijay Rajan',
      'expectedCost': 2800000,
      'currentCost': 2464000,
    },
    {
      'name': 'Salem Highway Bridge',
      'location': 'NH-47, Salem',
      'progress': 55,
      'budgetUsed': 58,
      'daysLeft': 60,
      'risk': 'Low',
      'manager': 'Lakshmi Devi',
      'expectedCost': 1500000,
      'currentCost': 870000,
    },
  ];

  static final List<Map<String, dynamic>> alerts = [
    {
      'type': 'Cost Overrun',
      'severity': 'High',
      'message': 'Current cost ₹49.4L exceeds budget by ₹2.6L (5% overrun)',
      'project': 'Coimbatore IT Park',
      'time': '2h ago',
    },
    {
      'type': 'Delay Risk',
      'severity': 'Medium',
      'message': 'Project is 13% behind schedule. Estimated 8 days delay.',
      'project': 'Madurai Residential Complex',
      'time': '5h ago',
    },
    {
      'type': 'Material Shortage',
      'severity': 'High',
      'message': 'Cement stock below minimum. Only 150 bags remaining.',
      'project': 'Chennai Metro Tower - Phase 2',
      'time': '1d ago',
    },
    {
      'type': 'Cost Overrun',
      'severity': 'Medium',
      'message': 'Labor wages 12% higher than estimated for this week.',
      'project': 'Salem Highway Bridge',
      'time': '1d ago',
    },
    {
      'type': 'Delay Risk',
      'severity': 'High',
      'message': 'Weather delays expected. Monsoon forecast for next 3 days.',
      'project': 'Coimbatore IT Park',
      'time': '2d ago',
    },
  ];

  static final List<Map<String, dynamic>> workers = [
    {
      'id': 'W001',
      'name': 'Murugan',
      'role': 'Mason',
      'rate': 800,
      'present': false,
    },
    {
      'id': 'W002',
      'name': 'Kumar',
      'role': 'Helper',
      'rate': 500,
      'present': false,
    },
    {
      'id': 'W003',
      'name': 'Ravi',
      'role': 'Electrician',
      'rate': 1000,
      'present': false,
    },
    {
      'id': 'W004',
      'name': 'Selvam',
      'role': 'Plumber',
      'rate': 900,
      'present': false,
    },
    {
      'id': 'W005',
      'name': 'Dhanush',
      'role': 'Carpenter',
      'rate': 850,
      'present': false,
    },
    {
      'id': 'W006',
      'name': 'Karthik',
      'role': 'Helper',
      'rate': 500,
      'present': false,
    },
  ];

  static final List<Map<String, dynamic>> materials = [
    {
      'id': 'M001',
      'name': 'Cement',
      'available': 450,
      'unit': 'bags',
    },
    {
      'id': 'M002',
      'name': 'Steel Rods (12mm)',
      'available': 850,
      'unit': 'kg',
    },
    {
      'id': 'M003',
      'name': 'Sand',
      'available': 15,
      'unit': 'tons',
    },
    {
      'id': 'M004',
      'name': 'Bricks',
      'available': 5000,
      'unit': 'pcs',
    },
    {
      'id': 'M005',
      'name': 'Paint',
      'available': 120,
      'unit': 'liters',
    },
  ];

  static final Map<String, dynamic> costBreakdown = {
    'totalBudget': 12500000,
    'currentCost': 9200000,
    'invoices': 6800000,
    'wages': 2400000,
    'remaining': 3300000,
    'utilizationPercent': 73.6,
  };

  static final List<Map<String, dynamic>> weeklyPayments = [
    {
      'workerId': 'W001',
      'workerName': 'Murugan',
      'weekNumber': 52,
      'year': 2025,
      'grossAmount': 5600,
      'deductions': 500,
      'netAmount': 5100,
      'status': 'PENDING',
    },
    {
      'workerId': 'W002',
      'workerName': 'Kumar',
      'weekNumber': 52,
      'year': 2025,
      'grossAmount': 3500,
      'deductions': 0,
      'netAmount': 3500,
      'status': 'PENDING',
    },
    {
      'workerId': 'W003',
      'workerName': 'Ravi',
      'weekNumber': 52,
      'year': 2025,
      'grossAmount': 7000,
      'deductions': 1000,
      'netAmount': 6000,
      'status': 'APPROVED',
    },
  ];

  static final List<Map<String, dynamic>> dprHistory = [
    {
      'id': 'DPR001',
      'date': '2026-01-01',
      'project': 'Chennai Metro Tower - Phase 2',
      'photos': 5,
      'status': 'VERIFIED',
      'integrityScore': 95,     
      'workersPresent': 8,
    },
    {
      'id': 'DPR002',
      'date': '2026-01-01',
      'project': 'Coimbatore IT Park',
      'photos': 3,
      'status': 'SUSPICIOUS',
      'integrityScore': 62,
      'workersPresent': 5,
    },
    {
      'id': 'DPR003',
      'date': '2025-12-31',
      'project': 'Madurai Residential Complex',
      'photos': 7,
      'status': 'VERIFIED',
      'integrityScore': 98,
      'workersPresent': 12,
    },
  ];
}
