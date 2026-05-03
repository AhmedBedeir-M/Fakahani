import 'package:fakahani/viewmodels/main_viewmodel.dart';
import 'package:fakahani/views/home_view.dart';
import 'package:fakahani/views/search_view.dart';
import 'package:fakahani/widgets/bottom_nav_bar.dart';
import 'package:flutter/material.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  late final MainViewModel _vm;

  static const List<Widget> _pages = [
    HomeView(),
    _PlaceholderView(label: 'Favourite'),
    SearchView(),
    _PlaceholderView(label: 'Profile'),
    _PlaceholderView(label: 'Menu'),
  ];

  @override
  void initState() {
    super.initState();
    _vm = MainViewModel();
  }

  @override
  void dispose() {
    _vm.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _vm,
      builder: (context, _) {
        return Scaffold(
          body: IndexedStack(
            index: _vm.selectedIndex,
            children: _pages,
          ),
          bottomNavigationBar: CustomBottomNavBar(
            selectedIndex: _vm.selectedIndex,
            onItemTapped: _vm.selectTab,
          ),
        );
      },
    );
  }
}

class _PlaceholderView extends StatelessWidget {
  const _PlaceholderView({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.w600,
          color: Color(0xFF1A1A1A),
        ),
      ),
    );
  }
}
