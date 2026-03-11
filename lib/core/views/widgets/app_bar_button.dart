import 'package:flutter/material.dart';
import 'package:news_app/core/utils/theme/app_colors.dart';

class AppBarButton extends StatelessWidget {
  final IconData iconData;
  final VoidCallback onTap;
  final bool hasPaddingBetween;

  const AppBarButton({
    super.key,
    required this.iconData,
    required this.onTap,
    this.hasPaddingBetween = false,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: DecoratedBox(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: AppColors.grey2,
        ),
        child: Padding(
          padding: EdgeInsets.all(hasPaddingBetween ? 8.0 : 0.0),
          child: Icon(
            iconData,
            color: AppColors.black,
          ),
        ),
      ),
    );
  }
}



// import 'package:flutter/material.dart';
// import 'package:news_app/core/utils/theme/app_colors.dart';

// // Improved AppBarButton
// class AppBarButton extends StatelessWidget {
//   final IconData iconData;
//   final VoidCallback onTap;
//   final bool hasPaddingBetween;
  
//   const AppBarButton({
//     super.key,
//     required this.iconData,
//     required this.onTap,
//     this.hasPaddingBetween = false,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Material(
//       color: Colors.transparent,
//       child: InkWell(
//         onTap: onTap,
//         borderRadius: BorderRadius.circular(12),
//         child: Container(
//           padding: EdgeInsets.all(hasPaddingBetween ? 10.0 : 8.0),
//           decoration: BoxDecoration(
//             color: Colors.white,
//             borderRadius: BorderRadius.circular(12),
//             boxShadow: [
//               BoxShadow(
//                 color: Colors.black.withOpacity(0.06),
//                 blurRadius: 8,
//                 offset: const Offset(0, 2),
//               ),
//             ],
//           ),
//           child: Icon(
//             iconData,
//             color: Colors.grey[800],
//             size: 22,
//           ),
//         ),
//       ),
//     );
//   }
// }

// // Improved TitleHeadlineWidget
// class TitleHeadlineWidget extends StatelessWidget {
//   final String title;
//   final VoidCallback onTap;
  
//   const TitleHeadlineWidget({
//     super.key,
//     required this.title,
//     required this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       children: [
//         Expanded(
//           child: Row(
//             children: [
//               Container(
//                 width: 4,
//                 height: 24,
//                 decoration: BoxDecoration(
//                   color: AppColors.primary,
//                   borderRadius: BorderRadius.circular(2),
//                 ),
//               ),
//               const SizedBox(width: 12),
//               Text(
//                 title,
//                 style: Theme.of(context).textTheme.titleLarge!.copyWith(
//                       fontWeight: FontWeight.bold,
//                       fontSize: 20,
//                     ),
//               ),
//             ],
//           ),
//         ),
//         TextButton.icon(
//           onPressed: onTap,
//           icon: Text(
//             'View All',
//             style: TextStyle(
//               color: AppColors.primary,
//               fontWeight: FontWeight.w600,
//               fontSize: 14,
//             ),
//           ),
//           label: Icon(
//             Icons.arrow_forward_ios_rounded,
//             size: 14,
//             color: AppColors.primary,
//           ),
//           style: TextButton.styleFrom(
//             padding: const EdgeInsets.symmetric(horizontal: 8),
//           ),
//         ),
//       ],
//     );
//   }
// }