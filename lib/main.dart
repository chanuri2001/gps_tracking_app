import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gps_tracking_app/screens/profile_screen.dart';
import 'package:gps_tracking_app/screens/settings_screen.dart';
import 'package:gps_tracking_app/screens/topup_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/notifications_screen.dart';
import 'screens/alerts_screen.dart';
import 'screens/map_screen.dart';
import 'screens/vehicle_details_screen.dart';
import 'screens/history_screen.dart';
import 'models/user_model.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ),
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Fleet Management',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: const Color(0xFFF5F5F5),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          elevation: 0,
          centerTitle: true,
          titleTextStyle: TextStyle(
            color: Colors.black54,
            fontSize: 18,
            fontWeight: FontWeight.w500,
          ),
          iconTheme: IconThemeData(color: Colors.black54),
        ),
        tabBarTheme: const TabBarTheme(
          labelColor: Colors.black,
          unselectedLabelColor: Colors.black38,
          indicatorSize: TabBarIndicatorSize.label,
        ),
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 6; // Start with Dashboard
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  // Mock user data
  final User user = User(
    id: '1',
    name: 'John Doe',
    email: 'johndoe@gmail.com',
    photoUrl: null,
    favoriteVehicles: ['BMW X5', 'MERCEDES'],
    alertPreferences: {
      'movement': true,
      'ignition': true,
      'speedViolation': true,
    },
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      appBar: AppBar(
        title: _getTitle(),
        leading: IconButton(
          icon: const Icon(Icons.menu),
          onPressed: () {
            _scaffoldKey.currentState?.openDrawer();
          },
        ),
        actions: _getActions(),
      ),
      drawer: _buildDrawer(),
      body: _getBody(),
      bottomNavigationBar: _currentIndex == 3 ? _buildMapBottomBar() : null,
    );
  }

  Widget _buildDrawer() {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          UserAccountsDrawerHeader(
            decoration: const BoxDecoration(color: Color(0xFF2C3E50)),
            accountName: Text(user.name),
            accountEmail: Text(user.email),
            currentAccountPicture: CircleAvatar(
              backgroundColor: Colors.white,
              child: Text(
                user.name.substring(0, 1),
                style: const TextStyle(fontSize: 24.0),
              ),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.map),
            title: const Text('Map'),
            onTap: () {
              _navigateTo(0);
            },
          ),
          ListTile(
            leading: const Icon(Icons.devices),
            title: const Text('Devices'),
            onTap: () {
              _navigateTo(1);
            },
          ),
          ListTile(
            leading: const Icon(Icons.history),
            title: const Text('History'),
            onTap: () {
              _navigateTo(2);
            },
          ),
          ListTile(
            leading: const Icon(Icons.sensors),
            title: const Text('Sensors'),
            onTap: () {
              _navigateTo(3);
            },
          ),
          ListTile(
            leading: const Icon(Icons.notifications),
            title: const Text('Alerts'),
            onTap: () {
              _navigateTo(4);
            },
          ),
          ListTile(
            leading: const Icon(Icons.message),
            title: const Text('Notifications'),
            onTap: () {
              _navigateTo(5);
            },
          ),
          ListTile(
            leading: const Icon(Icons.dashboard),
            title: const Text('Dashboard'),
            onTap: () {
              _navigateTo(6);
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.account_balance_wallet),
            title: const Text('Topup'),
            onTap: () {
              _navigateTo(7);
            },
          ),
          ListTile(
            leading: const Icon(Icons.person),
            title: const Text('Profile'),
            onTap: () {
              _navigateTo(8);
            },
          ),
          ListTile(
            leading: const Icon(Icons.settings),
            title: const Text('Settings'),
            onTap: () {
              _navigateTo(9);
            },
          ),
          ListTile(
            leading: const Icon(Icons.help),
            title: const Text('Support'),
            onTap: () {
              _navigateTo(10);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildMapBottomBar() {
    return BottomAppBar(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () {},
            tooltip: 'Prev',
          ),
          IconButton(
            icon: const Icon(Icons.arrow_forward),
            onPressed: () {},
            tooltip: 'Next',
          ),
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () {},
            tooltip: 'You',
          ),
          IconButton(
            icon: const Icon(Icons.follow_the_signs),
            onPressed: () {},
            tooltip: 'Follow',
          ),
          IconButton(
            icon: const Icon(Icons.streetview),
            onPressed: () {},
            tooltip: 'Streetview',
          ),
        ],
      ),
    );
  }

  void _navigateTo(int index) {
    setState(() {
      _currentIndex = index;
    });
    Navigator.pop(context);
  }

  Text _getTitle() {
    switch (_currentIndex) {
      case 0:
        return const Text('MAP');
      case 1:
        return const Text('DEVICES');
      case 2:
        return const Text('HISTORY');
      case 3:
        return const Text('BMW X5');
      case 4:
        return const Text('ALERTS');
      case 5:
        return const Text('NOTIFICATIONS');
      case 6:
        return const Text('DASHBOARD');
      case 7:
        return const Text('TOPUP');
      case 8:
        return const Text('PROFILE');
      case 9:
        return const Text('SETTINGS');
      case 10:
        return const Text('SUPPORT');
      default:
        return const Text('FLEET MANAGEMENT');
    }
  }

  List<Widget> _getActions() {
    List<Widget> actions = [];

    if (_currentIndex == 0) {
      actions.add(IconButton(icon: const Icon(Icons.search), onPressed: () {}));
      actions.add(IconButton(icon: const Icon(Icons.layers), onPressed: () {}));
    } else if (_currentIndex == 4) {
      actions.add(
        IconButton(icon: const Icon(Icons.filter_list), onPressed: () {}),
      );
    } else if (_currentIndex == 5) {
      actions.add(
        IconButton(icon: const Icon(Icons.filter_list), onPressed: () {}),
      );
    } else if (_currentIndex == 2) {
      actions.add(IconButton(icon: const Icon(Icons.layers), onPressed: () {}));
    } else if (_currentIndex == 6) {
      actions.add(
        IconButton(icon: const Icon(Icons.refresh), onPressed: () {}),
      );
    }

    return actions;
  }

  Widget _getBody() {
    switch (_currentIndex) {
      case 0:
        return const MapScreen();
      case 2:
        return const HistoryScreen();
      case 3:
        return const VehicleDetailsScreen(vehicleId: 'BMW X5');
      case 4:
        return const AlertsScreen();
      case 5:
        return const NotificationsScreen();
      case 6:
        return const DashboardScreen();
      case 7:
        return const TopupScreen();
      case 8:
        return const ProfileScreen();
      case 9:
        return const SettingsScreen();
      default:
        return Center(
          child: Text(
            'Screen not implemented: ${_getTitle().data}',
            style: const TextStyle(fontSize: 18),
          ),
        );
    }
  }
}
