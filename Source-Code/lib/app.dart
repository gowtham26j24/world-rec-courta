import 'package:material_ui/material_ui.dart';

import 'models/skillflow_data.dart';
import 'screens/auth_screens.dart';
import 'screens/centre_screens.dart';
import 'screens/course_screens.dart';
import 'screens/home_screen.dart';
import 'screens/login_screen.dart';
import 'screens/saved_profile_screens.dart';
import 'screens/splash_screen.dart';
import 'screens/welcome_screen.dart';
import 'theme/app_theme.dart';

class SkillFlowApp extends StatefulWidget {
  const SkillFlowApp({super.key});

  @override
  State<SkillFlowApp> createState() => _SkillFlowAppState();
}

class _SkillFlowAppState extends State<SkillFlowApp> {
  final _navigatorKey = GlobalKey<NavigatorState>();
  int _selectedIndex = 0;
  bool _showSplash = true;
  bool _showWelcome = true;
  bool _showLogin = false;
  bool _showRegistration = false;
  String _profileName = 'SkillFlow Learner';
  String _profileEmail = 'learner@skillflow.app';
  String _profilePhone = '+91 98765 43210';
  final Set<String> _favouriteIds = {};

  void _openMainApp() {
    setState(() {
      _showWelcome = false;
      _showSplash = false;
      _showLogin = false;
      _showRegistration = false;
      _selectedIndex = 0;
    });
  }

  void _openCourse(SkillCourse course) {
    _navigatorKey.currentState?.push(
      MaterialPageRoute<void>(
        builder: (_) => StatefulBuilder(
          builder: (detailContext, setDetailState) => CourseDetailsScreen(
            course: course,
            isFavourite: _favouriteIds.contains(course.id),
            onFavourite: () {
              setState(() {
                if (_favouriteIds.contains(course.id)) {
                  _favouriteIds.remove(course.id);
                } else {
                  _favouriteIds.add(course.id);
                }
              });
              setDetailState(() {});
            },
          ),
        ),
      ),
    );
  }

  void _openCentre(TrainingCentre centre) {
    _navigatorKey.currentState?.push(
      MaterialPageRoute<void>(
        builder: (_) => CentreDetailsScreen(centre: centre),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorKey: _navigatorKey,
      title: 'SkillFlow',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.light,
      home: _showSplash
          ? SplashScreen(onFinished: () => setState(() => _showSplash = false))
          : _showWelcome
              ? WelcomeScreen(
                  onGetStarted: () => setState(() {
                    _showWelcome = false;
                    _showRegistration = true;
                  }),
                  onLogin: () => setState(() {
                    _showWelcome = false;
                    _showLogin = true;
                  }),
                )
              : _showRegistration
                  ? RegistrationScreen(
                      onRegistered: (name, email, phone) {
                        setState(() {
                          _profileName = name;
                          _profileEmail = email;
                          _profilePhone = phone;
                        });
                        _openMainApp();
                      },
                    )
                  : _showLogin
                      ? LoginScreen(
                          onLogin: _openMainApp,
                          onBack: () => setState(() {
                            _showLogin = false;
                            _showWelcome = true;
                          }),
                          onForgotPassword: () {
                            _navigatorKey.currentState?.push(
                              MaterialPageRoute<void>(
                                builder: (_) => const ForgotPasswordScreen(),
                              ),
                            );
                          },
                        )
                      : Scaffold(
                          body: IndexedStack(
                            index: _selectedIndex,
                            children: [
                              HomeScreen(
                                onCourse: _openCourse,
                                onCentre: _openCentre,
                              ),
                              ExploreScreen(
                                onCourse: _openCourse,
                                onCompare: () {
                                  _navigatorKey.currentState?.push(
                                    MaterialPageRoute<void>(
                                      builder: (_) => const CourseComparisonScreen(),
                                    ),
                                  );
                                },
                                onCentres: () {
                                  _navigatorKey.currentState?.push(
                                    MaterialPageRoute<void>(
                                      builder: (_) => CentreListScreen(onCentre: _openCentre),
                                    ),
                                  );
                                },
                              ),
                              SavedScreen(
                                favouriteIds: _favouriteIds,
                                onCourse: _openCourse,
                              ),
                              ProfileScreen(
                                name: _profileName,
                                email: _profileEmail,
                                phone: _profilePhone,
                                onEdit: (name, email, phone) {
                                  setState(() {
                                    _profileName = name;
                                    _profileEmail = email;
                                    _profilePhone = phone;
                                  });
                                },
                                onLogout: () => setState(() {
                                  _showWelcome = true;
                                  _showLogin = false;
                                  _showRegistration = false;
                                  _selectedIndex = 0;
                                }),
                              ),
                            ],
                          ),
                          bottomNavigationBar: NavigationBar(
                            selectedIndex: _selectedIndex,
                            onDestinationSelected: (index) =>
                                setState(() => _selectedIndex = index),
                            destinations: const [
                              NavigationDestination(
                                icon: Icon(Icons.home_outlined),
                                selectedIcon: Icon(Icons.home),
                                label: 'Home',
                              ),
                              NavigationDestination(
                                icon: Icon(Icons.explore_outlined),
                                selectedIcon: Icon(Icons.explore),
                                label: 'Explore',
                              ),
                              NavigationDestination(
                                icon: Icon(Icons.favorite_outline),
                                selectedIcon: Icon(Icons.favorite),
                                label: 'Saved',
                              ),
                              NavigationDestination(
                                icon: Icon(Icons.person_outline),
                                selectedIcon: Icon(Icons.person),
                                label: 'Profile',
                              ),
                            ],
                          ),
                        ),
    );
  }
}
