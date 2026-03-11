// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart';
// import 'package:news_app/core/models/article_model.dart';
// import 'package:news_app/core/utils/theme/app_colors.dart';
// import 'package:news_app/core/views/widgets/app_bar_button.dart';
// import 'package:url_launcher/url_launcher.dart';

// class ArticleDetailsPage extends StatelessWidget {
//   final Article article;
//   const ArticleDetailsPage({
//     super.key,
//     required this.article,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final size = MediaQuery.sizeOf(context);
//     final parsedDate =
//         DateTime.parse(article.publishedAt ?? DateTime.now().toString());
//     final formattedDate = DateFormat.yMMMd().format(parsedDate);

//     return Scaffold(
//       body: Stack(
//         children: [
//           CachedNetworkImage(
//             imageUrl: article.urlToImage ??
//                 'https://developers.elementor.com/docs/assets/img/elementor-placeholder-image.png',
//             width: double.infinity,
//             height: size.height * 0.5,
//             fit: BoxFit.cover,
//           ),
//           Container(
//             height: size.height * 0.5,
//             width: double.infinity,
//             decoration: BoxDecoration(
//               gradient: LinearGradient(
//                 end: Alignment.center,
//                 begin: Alignment.bottomCenter,
//                 colors: [
//                   AppColors.black.withOpacity(0.8),
//                   AppColors.black.withOpacity(0.1),
//                 ],
//               ),
//             ),
//           ),
//           Positioned(
//             top: size.height * 0.06,
//             left: 8,
//             right: 8,
//             child: SizedBox(
//               width: size.width,
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   AppBarButton(
//                     iconData: Icons.arrow_back_ios_new_outlined,
//                     hasPaddingBetween: true,
//                     onTap: () => Navigator.pop(context),
//                   ),
//                   Row(
//                     children: [
//                       AppBarButton(
//                         iconData: Icons.favorite_border,
//                         hasPaddingBetween: true,
//                         onTap: () {},
//                       ),
//                       const SizedBox(width: 8),
//                       AppBarButton(
//                         iconData: Icons.share,
//                         hasPaddingBetween: true,
//                         onTap: () {},
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ),
//           Padding(
//             padding: EdgeInsets.only(
//               top: size.height * 0.28,
//             ),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: 16,
//                   ),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       DecoratedBox(
//                         decoration: BoxDecoration(
//                           color: AppColors.primary,
//                           borderRadius: BorderRadius.circular(16),
//                         ),
//                         child: Padding(
//                           padding: const EdgeInsets.all(8.0),
//                           child: Text(
//                             'General',
//                             style:
//                                 Theme.of(context).textTheme.bodyLarge!.copyWith(
//                                       color: AppColors.white,
//                                       fontWeight: FontWeight.bold,
//                                     ),
//                           ),
//                         ),
//                       ),
//                       const SizedBox(height: 8),
//                       Text(
//                         article.title ?? '',
//                         maxLines: 2,
//                         overflow: TextOverflow.ellipsis,
//                         style: Theme.of(context)
//                             .textTheme
//                             .headlineMedium!
//                             .copyWith(
//                               color: AppColors.white,
//                               fontWeight: FontWeight.bold,
//                             ),
//                       ),
//                       const SizedBox(height: 8),
//                       ElevatedButton.icon(
//                         onPressed: () async {
//                           final url = article.url;
//                           if (url == null) return;

//                           final uri = Uri.parse(url);

//                           await launchUrl(
//                             uri,
//                             mode: LaunchMode.externalApplication,
//                           );
//                         },
//                         icon: const Icon(Icons.open_in_browser),
//                         label: const Text('اقرأ الخبر كامل'),
//                         style: ElevatedButton.styleFrom(
//                           minimumSize: const Size(double.infinity, 48),
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(16),
//                           ),
//                         ),
//                       ),
//                       Text(
//                         'Trending . $formattedDate . ',
//                         style: Theme.of(context).textTheme.labelLarge!.copyWith(
//                               color: AppColors.white,
//                             ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 const SizedBox(height: 16),
//                 Expanded(
//                   child: Container(
//                     width: double.infinity,
//                     decoration: const BoxDecoration(
//                       color: AppColors.white,
//                       borderRadius: BorderRadius.vertical(
//                         top: Radius.circular(36),
//                       ),
//                     ),
//                     child: Padding(
//                       padding: const EdgeInsets.all(
//                         24.0,
//                       ),
//                       child: Column(
//                         children: [
//                           Row(
//                             children: [
//                               CircleAvatar(
//                                 radius: 20,
//                                 backgroundImage: CachedNetworkImageProvider(
//                                   article.urlToImage ??
//                                       'https://developers.elementor.com/docs/assets/img/elementor-placeholder-image.png',
//                                 ),
//                               ),
//                               const SizedBox(width: 8),
//                               Text(
//                                 article.source?.name ?? 'UNKNOWN',
//                                 style: Theme.of(context)
//                                     .textTheme
//                                     .headlineSmall!
//                                     .copyWith(
//                                       fontWeight: FontWeight.w500,
//                                     ),
//                               ),
//                             ],
//                           ),
//                           const SizedBox(height: 24),
//                           Text(
//                             (article.description ?? '') +
//                                 (article.content ?? ''),
//                             style: Theme.of(context)
//                                 .textTheme
//                                 .titleMedium!
//                                 .copyWith(
//                                   color: AppColors.black,
//                                 ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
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
import 'package:intl/intl.dart';
import 'package:news_app/core/models/article_model.dart';
import 'package:news_app/core/utils/theme/app_colors.dart';
import 'package:news_app/core/views/widgets/app_bar_button.dart';
import 'package:url_launcher/url_launcher.dart';

class ArticleDetailsPage extends StatelessWidget {
  final Article article;
  const ArticleDetailsPage({
    super.key,
    required this.article,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final parsedDate = DateTime.parse(article.publishedAt ?? DateTime.now().toString());
    final formattedDate = DateFormat.yMMMd().format(parsedDate);

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // Image Section
          Hero(
            tag: 'article_${article.title}',
            child: CachedNetworkImage(
              imageUrl: article.urlToImage ??
                  'https://developers.elementor.com/docs/assets/img/elementor-placeholder-image.png',
              width: double.infinity,
              height: size.height * 0.45,
              fit: BoxFit.cover,
            ),
          ),
          // Gradient Overlay
          Container(
            height: size.height * 0.45,
            width: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                end: Alignment.center,
                begin: Alignment.bottomCenter,
                colors: [
                  Colors.black.withOpacity(0.8),
                  Colors.black.withOpacity(0.4),
                  Colors.transparent,
                ],
              ),
            ),
          ),
          // App Bar
          Positioned(
            top: size.height * 0.05,
            left: 8,
            right: 8,
            child: SafeArea(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  AppBarButton(
                    iconData: Icons.arrow_back_ios_new_rounded,
                    hasPaddingBetween: true,
                    onTap: () => Navigator.pop(context),
                  ),
                  Row(
                    children: [
                      AppBarButton(
                        iconData: Icons.favorite_border_rounded,
                        hasPaddingBetween: true,
                        onTap: () {},
                      ),
                      const SizedBox(width: 8),
                      AppBarButton(
                        iconData: Icons.share_rounded,
                        hasPaddingBetween: true,
                        onTap: () {},
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          // Content
          Padding(
            padding: EdgeInsets.only(top: size.height * 0.35),
            child: Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Category Badge
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.primary,
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.primary.withOpacity(0.3),
                                blurRadius: 8,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Text(
                            'General',
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        // Title
                        Text(
                          article.title ?? '',
                          style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                                fontWeight: FontWeight.bold,
                                height: 1.3,
                                color: Colors.grey[900],
                              ),
                        ),
                        const SizedBox(height: 16),
                        // Meta Info
                        Row(
                          children: [
                            Icon(Icons.schedule, size: 16, color: Colors.grey[600]),
                            const SizedBox(width: 4),
                            Text(
                              formattedDate,
                              style: TextStyle(
                                color: Colors.grey[600],
                                fontSize: 13,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Container(
                              width: 4,
                              height: 4,
                              decoration: BoxDecoration(
                                color: Colors.grey[400],
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Icon(Icons.trending_up, size: 16, color: Colors.grey[600]),
                            const SizedBox(width: 4),
                            Text(
                              'Trending',
                              style: TextStyle(
                                color: Colors.grey[600],
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        // Read Full Article Button
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () async {
                              final url = article.url;
                              if (url == null) return;
                              await launchUrl(
                                Uri.parse(url),
                                mode: LaunchMode.externalApplication,
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primary,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                              elevation: 0,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: const [
                                Icon(Icons.open_in_browser_rounded, size: 20),
                                SizedBox(width: 8),
                                Text(
                                  'Read Full Article',
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Divider(height: 1),
                  // Article Content
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.all(24.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Source Info
                          Row(
                            children: [
                              Container(
                                width: 44,
                                height: 44,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: Colors.grey[300]!,
                                    width: 2,
                                  ),
                                ),
                                child: ClipOval(
                                  child: CachedNetworkImage(
                                    imageUrl: article.urlToImage ??
                                        'https://developers.elementor.com/docs/assets/img/elementor-placeholder-image.png',
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      article.source?.name ?? 'UNKNOWN',
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16,
                                      ),
                                    ),
                                    Text(
                                      'News Source',
                                      style: TextStyle(
                                        color: Colors.grey[600],
                                        fontSize: 12,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 24),
                          // Article Description
                          Text(
                            (article.description ?? '') + (article.content ?? ''),
                            style: TextStyle(
                              fontSize: 16,
                              height: 1.7,
                              color: Colors.grey[800],
                              letterSpacing: 0.2,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}