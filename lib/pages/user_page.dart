import 'package:flutter/material.dart';
import 'package:pauseguitare/theme/app_colors.dart';
import 'package:pauseguitare/widgets/user/favorites_tab.dart';
import 'package:pauseguitare/widgets/user/notifications_tab.dart';

class UserPage extends StatelessWidget {
  const UserPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Column(
        children: [
          Container(
            color: AppColors.tertiary,
            child: TabBar(
              labelColor: Colors.white,
              unselectedLabelColor: Colors.white70,
              indicatorColor: AppColors.primary,
              tabs: const [
                Tab(icon: Icon(Icons.favorite), text: 'Favoris'),
                Tab(icon: Icon(Icons.notifications), text: 'Notifications'),
              ],
            ),
          ),
          const Expanded(
            child: TabBarView(
              children: [FavoritesTab(), NotificationsTab()],
            ),
          ),
        ],
      ),
    );
  }
}
