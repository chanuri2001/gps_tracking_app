import 'package:flutter/material.dart';

class TopupScreen extends StatefulWidget {
  const TopupScreen({Key? key}) : super(key: key);

  @override
  State<TopupScreen> createState() => _TopupScreenState();
}

class _TopupScreenState extends State<TopupScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  
  // Mock subscription data
  final Map<String, dynamic> _subscriptionData = {
    'plan': 'Enterprise Fleet',
    'status': 'Active',
    'startDate': '2025-01-15',
    'endDate': '2026-01-14',
    'vehiclesIncluded': 20,
    'vehiclesActive': 14,
    'price': 199.99,
    'billingCycle': 'Monthly',
    'autoRenew': true,
    'nextBillingDate': '2025-06-15',
    'paymentMethod': 'Visa **** 4567',
  };
  
  // Mock payment history
  final List<Map<String, dynamic>> _paymentHistory = [
    {
      'date': '2025-05-15',
      'amount': 199.99,
      'status': 'Paid',
      'method': 'Visa **** 4567',
      'invoice': 'INV-2025-05-15-001',
    },
    {
      'date': '2025-04-15',
      'amount': 199.99,
      'status': 'Paid',
      'method': 'Visa **** 4567',
      'invoice': 'INV-2025-04-15-001',
    },
    {
      'date': '2025-03-15',
      'amount': 199.99,
      'status': 'Paid',
      'method': 'Visa **** 4567',
      'invoice': 'INV-2025-03-15-001',
    },
    {
      'date': '2025-02-15',
      'amount': 199.99,
      'status': 'Paid',
      'method': 'Visa **** 4567',
      'invoice': 'INV-2025-02-15-001',
    },
    {
      'date': '2025-01-15',
      'amount': 199.99,
      'status': 'Paid',
      'method': 'Visa **** 4567',
      'invoice': 'INV-2025-01-15-001',
    },
  ];
  
  // Topup options
  final List<Map<String, dynamic>> _topupOptions = [
    {
      'name': 'Basic',
      'vehicles': 5,
      'price': 49.99,
      'features': ['Real-time tracking', 'Basic alerts', 'Weekly reports'],
    },
    {
      'name': 'Standard',
      'vehicles': 10,
      'price': 99.99,
      'features': ['Real-time tracking', 'Advanced alerts', 'Daily reports', 'Sensor monitoring'],
      'recommended': true,
    },
    {
      'name': 'Premium',
      'vehicles': 20,
      'price': 199.99,
      'features': ['Real-time tracking', 'All alerts', 'Real-time reports', 'Full sensor suite', 'API access', 'Priority support'],
    },
    {
      'name': 'Enterprise',
      'vehicles': 50,
      'price': 399.99,
      'features': ['Real-time tracking', 'All alerts', 'Real-time reports', 'Full sensor suite', 'API access', 'Priority support', 'Custom integrations', 'Dedicated account manager'],
    },
  ];
  
  // Payment methods
  final List<Map<String, dynamic>> _paymentMethods = [
    {
      'type': 'visa',
      'number': '**** **** **** 4567',
      'expiry': '05/27',
      'name': 'John Doe',
      'isDefault': true,
    },
    {
      'type': 'mastercard',
      'number': '**** **** **** 8901',
      'expiry': '09/26',
      'name': 'John Doe',
      'isDefault': false,
    },
  ];
  
  int _selectedPlanIndex = 2; // Premium plan selected by default
  
  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }
  
  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('TOPUP'),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black54,
        elevation: 0,
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'SUBSCRIPTION'),
            Tab(text: 'PAYMENT HISTORY'),
            Tab(text: 'TOPUP'),
          ],
          labelStyle: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
          indicatorWeight: 3,
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildSubscriptionTab(),
          _buildPaymentHistoryTab(),
          _buildTopupTab(),
        ],
      ),
    );
  }
  
  Widget _buildSubscriptionTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSubscriptionCard(),
          const SizedBox(height: 20),
          _buildUsageSection(),
          const SizedBox(height: 20),
          _buildPaymentMethodsSection(),
        ],
      ),
    );
  }
  
  Widget _buildSubscriptionCard() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _subscriptionData['plan'],
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.green,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        _subscriptionData['status'],
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                Text(
                  '\$${_subscriptionData['price']}',
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            const Divider(),
            const SizedBox(height: 8),
            _buildInfoRow('Billing Cycle', _subscriptionData['billingCycle']),
            _buildInfoRow('Start Date', _subscriptionData['startDate']),
            _buildInfoRow('End Date', _subscriptionData['endDate']),
            _buildInfoRow('Next Billing', _subscriptionData['nextBillingDate']),
            _buildInfoRow('Payment Method', _subscriptionData['paymentMethod']),
            const SizedBox(height: 8),
            const Divider(),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const Text('Auto-Renew'),
                    const SizedBox(width: 8),
                    Switch(
                      value: _subscriptionData['autoRenew'],
                      onChanged: (value) {
                        setState(() {
                          _subscriptionData['autoRenew'] = value;
                        });
                      },
                      activeColor: Colors.blue,
                    ),
                  ],
                ),
                TextButton(
                  onPressed: () {
                    // Navigate to change plan
                    _tabController.animateTo(2); // Go to topup tab
                  },
                  child: const Text('CHANGE PLAN'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildUsageSection() {
    final vehiclesActive = _subscriptionData['vehiclesActive'];
    final vehiclesTotal = _subscriptionData['vehiclesIncluded'];
    final usagePercentage = vehiclesActive / vehiclesTotal;
    
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Usage',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            LinearProgressIndicator(
              value: usagePercentage,
              backgroundColor: Colors.grey[200],
              valueColor: AlwaysStoppedAnimation<Color>(
                usagePercentage > 0.9 ? Colors.red : Colors.blue,
              ),
              minHeight: 10,
              borderRadius: BorderRadius.circular(5),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '$vehiclesActive of $vehiclesTotal vehicles used',
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.grey,
                  ),
                ),
                Text(
                  '${(usagePercentage * 100).toInt()}%',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: usagePercentage > 0.9 ? Colors.red : Colors.blue,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            if (usagePercentage > 0.8)
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.amber[50],
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.amber),
                ),
                child: Row(
                  children: [
                    Icon(Icons.warning_amber_rounded, color: Colors.amber[700]),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'You are approaching your vehicle limit. Consider upgrading your plan.',
                        style: TextStyle(color: Colors.amber[900]),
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
  
  Widget _buildPaymentMethodsSection() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Payment Methods',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                TextButton.icon(
                  onPressed: () {
                    // Add payment method
                  },
                  icon: const Icon(Icons.add),
                  label: const Text('ADD'),
                ),
              ],
            ),
            const SizedBox(height: 16),
            ..._paymentMethods.map((method) => _buildPaymentMethodItem(method)),
          ],
        ),
      ),
    );
  }
  
  Widget _buildPaymentMethodItem(Map<String, dynamic> method) {
    IconData cardIcon;
    Color cardColor;
    
    switch (method['type']) {
      case 'visa':
        cardIcon = Icons.credit_card;
        cardColor = Colors.blue;
        break;
      case 'mastercard':
        cardIcon = Icons.credit_card;
        cardColor = Colors.red;
        break;
      default:
        cardIcon = Icons.credit_card;
        cardColor = Colors.grey;
    }
    
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[300]!),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: cardColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              cardIcon,
              color: cardColor,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  method['type'].toString().toUpperCase(),
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  method['number'],
                  style: TextStyle(
                    color: Colors.grey[600],
                  ),
                ),
                Text(
                  'Expires: ${method['expiry']}',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
          if (method['isDefault'])
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.green[50],
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.green),
              ),
              child: const Text(
                'Default',
                style: TextStyle(
                  color: Colors.green,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            )
          else
            TextButton(
              onPressed: () {
                // Set as default
              },
              child: const Text('Set Default'),
            ),
        ],
      ),
    );
  }
  
  Widget _buildPaymentHistoryTab() {
    return ListView.builder(
      itemCount: _paymentHistory.length,
      itemBuilder: (context, index) {
        final payment = _paymentHistory[index];
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: ListTile(
            title: Text(
              'Invoice: ${payment['invoice']}',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 4),
                Text('Date: ${payment['date']}'),
                Text('Payment Method: ${payment['method']}'),
              ],
            ),
            trailing: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  '\$${payment['amount']}',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: Colors.green,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    payment['status'],
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
            onTap: () {
              // View invoice details
            },
          ),
        );
      },
    );
  }
  
  Widget _buildTopupTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Select a Plan',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          ..._topupOptions.asMap().entries.map((entry) {
            final index = entry.key;
            final plan = entry.value;
            return _buildPlanCard(plan, index);
          }),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {
              // Process payment and upgrade
              _showPaymentConfirmationDialog();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              foregroundColor: Colors.white,
              minimumSize: const Size(double.infinity, 50),
            ),
            child: const Text('PROCEED TO PAYMENT'),
          ),
        ],
      ),
    );
  }
  
  Widget _buildPlanCard(Map<String, dynamic> plan, int index) {
    final isSelected = index == _selectedPlanIndex;
    final isRecommended = plan.containsKey('recommended') && plan['recommended'] == true;
    
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedPlanIndex = index;
        });
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        decoration: BoxDecoration(
          border: Border.all(
            color: isSelected ? Colors.blue : Colors.grey[300]!,
            width: isSelected ? 2 : 1,
          ),
          borderRadius: BorderRadius.circular(12),
          color: isSelected ? Colors.blue.withOpacity(0.05) : Colors.white,
        ),
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            plan['name'],
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            '${plan['vehicles']} vehicles',
                            style: TextStyle(
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Text(
                            '\$${plan['price']}',
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.blue,
                            ),
                          ),
                          const Text(
                            '/mo',
                            style: TextStyle(
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Features:',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  ...List.generate(
                    plan['features'].length,
                    (i) => Padding(
                      padding: const EdgeInsets.only(bottom: 4),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.check_circle,
                            color: Colors.green,
                            size: 16,
                          ),
                          const SizedBox(width: 8),
                          Text(plan['features'][i]),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  if (isSelected)
                    Container(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.blue,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      alignment: Alignment.center,
                      child: const Text(
                        'SELECTED',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                ],
              ),
            ),
            if (isRecommended)
              Positioned(
                top: 0,
                right: 0,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: const BoxDecoration(
                    color: Colors.orange,
                    borderRadius: BorderRadius.only(
                      topRight: Radius.circular(10),
                      bottomLeft: Radius.circular(10),
                    ),
                  ),
                  child: const Text(
                    'RECOMMENDED',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
  
  void _showPaymentConfirmationDialog() {
    final selectedPlan = _topupOptions[_selectedPlanIndex];
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Confirm Subscription'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Plan: ${selectedPlan['name']}'),
            Text('Price: \$${selectedPlan['price']}/month'),
            Text('Vehicles: ${selectedPlan['vehicles']}'),
            const SizedBox(height: 16),
            const Text('Payment Method:'),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey[300]!),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  const Icon(Icons.credit_card, color: Colors.blue),
                  const SizedBox(width: 8),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text('Visa **** 4567'),
                      Text(
                        'Expires: 05/27',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            child: const Text('CANCEL'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              // Process payment
              _showPaymentSuccessDialog();
            },
            child: const Text('CONFIRM PAYMENT'),
          ),
        ],
      ),
    );
  }
  
  void _showPaymentSuccessDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Payment Successful'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.check_circle,
              color: Colors.green,
              size: 64,
            ),
            const SizedBox(height: 16),
            const Text(
              'Your subscription has been updated successfully!',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              'Your new plan will be active immediately.',
              style: TextStyle(
                color: Colors.grey[600],
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
        actions: [
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              // Update subscription data
              setState(() {
                final selectedPlan = _topupOptions[_selectedPlanIndex];
                _subscriptionData['plan'] = selectedPlan['name'] + ' Fleet';
                _subscriptionData['price'] = selectedPlan['price'];
                _subscriptionData['vehiclesIncluded'] = selectedPlan['vehicles'];
                
                // Navigate back to subscription tab
                _tabController.animateTo(0);
              });
            },
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
  
  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              color: Colors.grey[600],
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}