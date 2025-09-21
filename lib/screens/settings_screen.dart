import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  // Settings state
  bool _notificationsEnabled = true;
  bool _soundEnabled = true;
  bool _vibrationEnabled = true;
  String _distanceUnit = 'Miles';
  String _temperatureUnit = 'Celsius';
  String _language = 'English';
  bool _darkMode = false;
  bool _autoRefresh = true;
  int _refreshInterval = 30; // seconds
  bool _showOfflineVehicles = true;
  bool _trackingEnabled = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SETTINGS'),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black54,
        elevation: 0,
      ),
      body: ListView(
        children: [
          _buildSectionHeader('Notifications'),
          _buildSwitchTile(
            'Enable Notifications',
            'Receive alerts and updates',
            _notificationsEnabled,
            (value) {
              setState(() {
                _notificationsEnabled = value;
              });
            },
          ),
          _buildSwitchTile(
            'Sound',
            'Play sound for notifications',
            _soundEnabled,
            (value) {
              setState(() {
                _soundEnabled = value;
              });
            },
          ),
          _buildSwitchTile(
            'Vibration',
            'Vibrate on notifications',
            _vibrationEnabled,
            (value) {
              setState(() {
                _vibrationEnabled = value;
              });
            },
          ),

          _buildSectionHeader('Display'),
          _buildDropdownTile(
            'Distance Unit',
            _distanceUnit,
            ['Miles', 'Kilometers'],
            (value) {
              setState(() {
                _distanceUnit = value!;
              });
            },
          ),
          _buildDropdownTile(
            'Temperature Unit',
            _temperatureUnit,
            ['Celsius', 'Fahrenheit'],
            (value) {
              setState(() {
                _temperatureUnit = value!;
              });
            },
          ),
          _buildDropdownTile(
            'Language',
            _language,
            ['English', 'Spanish', 'French', 'German', 'Chinese', 'Arabic'],
            (value) {
              setState(() {
                _language = value!;
              });
            },
          ),
          _buildSwitchTile('Dark Mode', 'Use dark theme', _darkMode, (value) {
            setState(() {
              _darkMode = value;
            });
          }),

          _buildSectionHeader('Map Settings'),
          _buildSwitchTile(
            'Show Offline Vehicles',
            'Display vehicles that are currently offline',
            _showOfflineVehicles,
            (value) {
              setState(() {
                _showOfflineVehicles = value;
              });
            },
          ),
          _buildSwitchTile(
            'Tracking',
            'Enable real-time tracking',
            _trackingEnabled,
            (value) {
              setState(() {
                _trackingEnabled = value;
              });
            },
          ),

          _buildSectionHeader('Data Refresh'),
          _buildSwitchTile(
            'Auto Refresh',
            'Automatically refresh data',
            _autoRefresh,
            (value) {
              setState(() {
                _autoRefresh = value;
              });
            },
          ),
          ListTile(
            title: const Text('Refresh Interval'),
            subtitle: Text('$_refreshInterval seconds'),
            trailing: SizedBox(
              width: 200,
              child: Slider(
                value: _refreshInterval.toDouble(),
                min: 10,
                max: 120,
                divisions: 11,
                label: '$_refreshInterval seconds',
                onChanged: (value) {
                  setState(() {
                    _refreshInterval = value.toInt();
                  });
                },
              ),
            ),
          ),

          _buildSectionHeader('Account'),
          ListTile(
            title: const Text('Change Password'),
            leading: const Icon(Icons.lock_outline),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              // Navigate to change password screen
            },
          ),
          ListTile(
            title: const Text('Privacy Settings'),
            leading: const Icon(Icons.privacy_tip_outlined),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              // Navigate to privacy settings
            },
          ),
          ListTile(
            title: const Text('Data Management'),
            leading: const Icon(Icons.storage_outlined),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              // Navigate to data management
            },
          ),

          _buildSectionHeader('About'),
          ListTile(
            title: const Text('Version'),
            subtitle: const Text('1.0.0 (Build 2025.05.21)'),
            leading: const Icon(Icons.info_outline),
          ),
          ListTile(
            title: const Text('Terms of Service'),
            leading: const Icon(Icons.description_outlined),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              // Show terms of service
            },
          ),
          ListTile(
            title: const Text('Privacy Policy'),
            leading: const Icon(Icons.policy_outlined),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              // Show privacy policy
            },
          ),
          ListTile(
            title: const Text('Licenses'),
            leading: const Icon(Icons.copyright_outlined),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              // Show open source licenses
            },
          ),

          const SizedBox(height: 40),
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 16.0,
              vertical: 8.0,
            ),
            child: ElevatedButton(
              onPressed: () {
                // Sign out
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 12),
              ),
              child: const Text('SIGN OUT'),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
      child: Text(
        title.toUpperCase(),
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: Colors.blue[700],
        ),
      ),
    );
  }

  Widget _buildSwitchTile(
    String title,
    String subtitle,
    bool value,
    Function(bool) onChanged,
  ) {
    return ListTile(
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: Switch(
        value: value,
        onChanged: onChanged,
        activeColor: Colors.blue,
      ),
    );
  }

  Widget _buildDropdownTile(
    String title,
    String currentValue,
    List<String> options,
    Function(String?) onChanged,
  ) {
    return ListTile(
      title: Text(title),
      trailing: DropdownButton<String>(
        value: currentValue,
        onChanged: onChanged,
        underline: Container(),
        items:
            options.map<DropdownMenuItem<String>>((String value) {
              return DropdownMenuItem<String>(value: value, child: Text(value));
            }).toList(),
      ),
    );
  }
}
