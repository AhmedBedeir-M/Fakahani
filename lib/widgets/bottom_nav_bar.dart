import 'package:fakahani/resoursces/app_color.dart';
import 'package:flutter/material.dart';

class CustomBottomNavBar extends StatelessWidget {
  const CustomBottomNavBar({
    super.key,
    required this.selectedIndex,
    required this.onItemTapped,
  });

  final int selectedIndex;
  final ValueChanged<int> onItemTapped;

  static const Color _inactiveColor = Color(0xFF1A1A1A);

  static const List<_NavItem> _items = [
    _NavItem(label: 'Home', activeIcon: Icons.home, inactiveIcon: Icons.home_outlined),
    _NavItem(label: 'Favourite', activeIcon: Icons.favorite, inactiveIcon: Icons.favorite_border),
    _NavItem(label: 'Search', activeIcon: Icons.search, inactiveIcon: Icons.search),
    _NavItem(label: 'Profile', activeIcon: Icons.person, inactiveIcon: Icons.person_outline),
    _NavItem(label: 'Menu', activeIcon: Icons.menu, inactiveIcon: Icons.menu),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(color: Color(0x14000000), blurRadius: 12, offset: Offset(0, -2)),
        ],
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 64,
          child: Row(
            children: List.generate(_items.length, (index) {
              return Expanded(
                child: _NavBarTile(
                  item: _items[index],
                  isActive: index == selectedIndex,
                  activeColor: AppColor.primary,
                  inactiveColor: _inactiveColor,
                  onTap: () => onItemTapped(index),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}

class _NavBarTile extends StatelessWidget {
  const _NavBarTile({
    required this.item,
    required this.isActive,
    required this.activeColor,
    required this.inactiveColor,
    required this.onTap,
  });

  final _NavItem item;
  final bool isActive;
  final Color activeColor;
  final Color inactiveColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = isActive ? activeColor : inactiveColor;
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeOut,
            height: 3,
            width: isActive ? 40 : 0,
            decoration: BoxDecoration(
              color: activeColor,
              borderRadius: const BorderRadius.vertical(bottom: Radius.circular(2)),
            ),
          ),
          const SizedBox(height: 8),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 200),
            child: Icon(
              isActive ? item.activeIcon : item.inactiveIcon,
              key: ValueKey(isActive),
              color: color,
              size: 24,
            ),
          ),
          const SizedBox(height: 3),
          AnimatedDefaultTextStyle(
            duration: const Duration(milliseconds: 200),
            style: TextStyle(
              color: color,
              fontSize: 11,
              fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
              letterSpacing: 0.1,
            ),
            child: Text(item.label),
          ),
        ],
      ),
    );
  }
}

class _NavItem {
  const _NavItem({
    required this.label,
    required this.activeIcon,
    required this.inactiveIcon,
  });

  final String label;
  final IconData activeIcon;
  final IconData inactiveIcon;
}
