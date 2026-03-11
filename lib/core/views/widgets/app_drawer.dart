// import 'package:flutter/material.dart';
// import 'package:news_app/core/utils/route/app_routes.dart';
// import 'package:news_app/core/utils/theme/app_colors.dart';

// class AppDrawer extends StatelessWidget {
//   const AppDrawer({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Drawer(
//       child: Column(
//         children: [
//           SizedBox(
//             width: double.infinity,
//             child: DrawerHeader(
//               decoration: const BoxDecoration(
//                 color: AppColors.primary,
//               ),
//               child: Text(
//                 'News App',
//                 style: Theme.of(context).textTheme.headlineMedium!.copyWith(
//                       color: AppColors.white,
//                       fontWeight: FontWeight.bold,
//                     ),
//               ),
//             ),
//           ),
//           ListTile(
//             leading: const Icon(Icons.home),
//             title: Text(
//               'Home',
//               style: Theme.of(context).textTheme.titleMedium,
//             ),
//             onTap: () {
//               Navigator.of(context).pop();
//             },
//           ),
//           const Divider(),
//           ListTile(
//             leading: const Icon(Icons.favorite_rounded),
//             title: Text(
//               'Favorites',
//               style: Theme.of(context).textTheme.titleMedium,
//             ),
//             onTap: () {
//               Navigator.of(context).pushNamed(AppRoutes.favorites);
//             },
//           ),
//           const Divider(),
//           ListTile(
//             leading: const Icon(Icons.person),
//             title: Text(
//               'Profile',
//               style: Theme.of(context).textTheme.titleMedium,
//             ),
//             onTap: () {},
//           ),
//           const Divider(),
//         ],
//       ),
//     );
//   }
// }



import 'package:flutter/material.dart';
import 'package:news_app/core/utils/route/app_routes.dart';
import 'package:news_app/core/utils/theme/app_colors.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          // Header
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(24, 60, 24, 24),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppColors.primary,
                  AppColors.primary.withOpacity(0.8),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.newspaper,
                    color: Colors.white,
                    size: 32,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'News App',
                  style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Stay Updated',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.9),
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          // Menu Items
          _DrawerItem(
            icon: Icons.home_rounded,
            title: 'Home',
            onTap: () => Navigator.of(context).pop(),
          ),
          _DrawerItem(
            icon: Icons.favorite_rounded,
            title: 'Favorites',
            onTap: () => Navigator.of(context).pushNamed(AppRoutes.favorites),
          ),
          _DrawerItem(
            icon: Icons.person_rounded,
            title: 'Profile',
            onTap: () {},
          ),
          const Divider(height: 32),
          _DrawerItem(
            icon: Icons.settings_rounded,
            title: 'Settings',
            onTap: () {},
          ),
          const Spacer(),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              'Version 1.0.0',
              style: TextStyle(
                color: Colors.grey[600],
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DrawerItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  const _DrawerItem({
    required this.icon,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: AppColors.primary.withOpacity(0.1),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: AppColors.primary, size: 22),
      ),
      title: Text(
        title,
        style: const TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: 15,
        ),
      ),
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
    );
  }
}