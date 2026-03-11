// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:intl/intl.dart';
// import 'package:news_app/core/cubit/favorite_actions/favorite_actions_cubit.dart';
// import 'package:news_app/core/models/article_model.dart';
// import 'package:news_app/core/utils/route/app_routes.dart';
// import 'package:news_app/core/utils/theme/app_colors.dart';

// class ArticleWidgetItem extends StatelessWidget {
//   final Article article;
//   final bool isSmaller;
//   final bool isFavorite;
//   const ArticleWidgetItem({
//     super.key,
//     required this.article,
//     this.isSmaller = false,
//     this.isFavorite = false,
//   });

//   @override
//   Widget build(BuildContext context) {
//     debugPrint(article.isFavorite.toString());
//     final favoriteActionsCubit = BlocProvider.of<FavoriteActionsCubit>(context);
//     final parsedDate =
//         DateTime.parse(article.publishedAt ?? DateTime.now().toString());
//     final formattedDate = DateFormat.yMMMd().format(parsedDate);
//     return InkWell(
//       onTap: () => Navigator.of(context).pushNamed(
//         AppRoutes.articleDetails,
//         arguments: article,
//       ),
//       child: Row(
//         children: [
//           Stack(
//             children: [
//               ClipRRect(
//                 borderRadius: BorderRadius.circular(16),
//                 child: CachedNetworkImage(
//                   imageUrl: article.urlToImage ??
//                       'https://developers.elementor.com/docs/assets/img/elementor-placeholder-image.png',
//                   width: isSmaller ? 140 : 170,
//                   height: isSmaller ? 150 : 180,
//                   fit: BoxFit.cover,
//                 ),
//               ),
//               PositionedDirectional(
//                 top: 8,
//                 end: 8,
//                 child: BlocBuilder<FavoriteActionsCubit, FavoriteActionsState>(
//                   bloc: favoriteActionsCubit,
//                   buildWhen: (previous, current) =>
//                       (current is DoingFavorite &&
//                           current.title == article.title) ||
//                       (current is FavoriteAdded &&
//                           current.title == article.title) ||
//                       (current is FavoriteRemoved &&
//                           current.title == article.title) ||
//                       (current is DoingFavoriteError &&
//                           current.title == article.title),
//                   builder: (context, state) {
//                     if (state is DoingFavorite) {
//                       return const CircularProgressIndicator.adaptive();
//                     } else if (state is FavoriteAdded ||
//                         (state is FavoriteRemoved && !isFavorite)) {
//                       return InkWell(
//                         onTap: () async =>
//                             await favoriteActionsCubit.setFavorite(article),
//                         child: DecoratedBox(
//                           decoration: const BoxDecoration(
//                             color: AppColors.white,
//                             shape: BoxShape.circle,
//                           ),
//                           child: Padding(
//                             padding: const EdgeInsets.all(4.0),
//                             child: Icon(
//                               state is FavoriteAdded
//                                   ? Icons.favorite_rounded
//                                   : Icons.favorite_border_outlined,
//                             ),
//                           ),
//                         ),
//                       );
//                     }
//                     return InkWell(
//                       onTap: () async =>
//                           await favoriteActionsCubit.setFavorite(article),
//                       child: DecoratedBox(
//                         decoration: const BoxDecoration(
//                           color: AppColors.white,
//                           shape: BoxShape.circle,
//                         ),
//                         child: Padding(
//                           padding: const EdgeInsets.all(4.0),
//                           child: Icon(
//                             article.isFavorite
//                                 ? Icons.favorite_rounded
//                                 : Icons.favorite_border_outlined,
//                           ),
//                         ),
//                       ),
//                     );
//                   },
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(width: 16),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   formattedDate,
//                   style: Theme.of(context).textTheme.labelLarge!.copyWith(
//                         color: AppColors.grey,
//                       ),
//                 ),
//                 const SizedBox(height: 8),
//                 Text(
//                   article.title ?? '',
//                   maxLines: isSmaller ? 2 : 3,
//                   overflow: TextOverflow.ellipsis,
//                   style: Theme.of(context).textTheme.titleLarge!.copyWith(
//                         fontWeight: FontWeight.bold,
//                       ),
//                 ),
//                 const SizedBox(height: 16),
//                 Text(
//                   article.source?.name ?? '',
//                   style: Theme.of(context).textTheme.labelLarge,
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }



import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:news_app/core/cubit/favorite_actions/favorite_actions_cubit.dart';
import 'package:news_app/core/models/article_model.dart';
import 'package:news_app/core/utils/route/app_routes.dart';
import 'package:news_app/core/utils/theme/app_colors.dart';

class ArticleWidgetItem extends StatelessWidget {
  final Article article;
  final bool isSmaller;
  final bool isFavorite;
  const ArticleWidgetItem({
    super.key,
    required this.article,
    this.isSmaller = false,
    this.isFavorite = false,
  });

  @override
  Widget build(BuildContext context) {
    final favoriteActionsCubit = BlocProvider.of<FavoriteActionsCubit>(context);
    final parsedDate = DateTime.parse(article.publishedAt ?? DateTime.now().toString());
    final formattedDate = DateFormat.yMMMd().format(parsedDate);

    return InkWell(
      onTap: () => Navigator.of(context).pushNamed(
        AppRoutes.articleDetails,
        arguments: article,
      ),
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            // Image with gradient overlay
            Hero(
              tag: 'article_${article.title}',
              child: Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: CachedNetworkImage(
                      imageUrl: article.urlToImage ??
                          'https://developers.elementor.com/docs/assets/img/elementor-placeholder-image.png',
                      width: isSmaller ? 120 : 150,
                      height: isSmaller ? 130 : 160,
                      fit: BoxFit.cover,
                      placeholder: (context, url) => Container(
                        color: Colors.grey[200],
                        child: const Center(child: CircularProgressIndicator()),
                      ),
                    ),
                  ),
                  // Gradient overlay for better favorite icon visibility
                  Container(
                    width: isSmaller ? 120 : 150,
                    height: isSmaller ? 130 : 160,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      gradient: LinearGradient(
                        begin: Alignment.topRight,
                        end: Alignment.bottomLeft,
                        colors: [
                          Colors.black.withOpacity(0.3),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                  // Favorite button
                  PositionedDirectional(
                    top: 6,
                    end: 6,
                    child: BlocBuilder<FavoriteActionsCubit, FavoriteActionsState>(
                      bloc: favoriteActionsCubit,
                      buildWhen: (previous, current) =>
                          (current is DoingFavorite && current.title == article.title) ||
                          (current is FavoriteAdded && current.title == article.title) ||
                          (current is FavoriteRemoved && current.title == article.title) ||
                          (current is DoingFavoriteError && current.title == article.title),
                      builder: (context, state) {
                        final isFav = state is FavoriteAdded || article.isFavorite;
                        
                        if (state is DoingFavorite && state.title == article.title) {
                          return Container(
                            padding: const EdgeInsets.all(6),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.95),
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.1),
                                  blurRadius: 8,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: const SizedBox(
                              width: 16,
                              height: 16,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            ),
                          );
                        }

                        return GestureDetector(
                          onTap: () => favoriteActionsCubit.setFavorite(article),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            padding: const EdgeInsets.all(6),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.95),
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.1),
                                  blurRadius: 8,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Icon(
                              isFav ? Icons.favorite : Icons.favorite_border,
                              size: 18,
                              color: isFav ? Colors.red : Colors.grey[700],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            // Content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Source and Date
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          article.source?.name ?? 'Unknown',
                          style: Theme.of(context).textTheme.labelSmall!.copyWith(
                                color: AppColors.primary,
                                fontWeight: FontWeight.w600,
                                letterSpacing: 0.5,
                              ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Container(
                        width: 3,
                        height: 3,
                        decoration: BoxDecoration(
                          color: Colors.grey[400],
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        formattedDate,
                        style: Theme.of(context).textTheme.labelSmall!.copyWith(
                              color: Colors.grey[600],
                            ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  // Title
                  Text(
                    article.title ?? '',
                    maxLines: isSmaller ? 3 : 4,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.titleMedium!.copyWith(
                          fontWeight: FontWeight.w700,
                          height: 1.3,
                          color: Colors.grey[900],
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
}