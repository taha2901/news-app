// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:news_app/core/utils/route/app_routes.dart';
// import 'package:news_app/core/views/widgets/app_bar_button.dart';
// import 'package:news_app/core/views/widgets/app_drawer.dart';
// import 'package:news_app/features/home/cubit/home_cubit.dart';
// import 'package:news_app/features/home/views/widgets/custom_carousel_slider.dart';
// import 'package:news_app/features/home/views/widgets/recommendation_list_widget.dart';
// import 'package:news_app/features/home/views/widgets/title_headline_widget.dart';

// class HomePage extends StatefulWidget {
//   const HomePage({super.key});

//   @override
//   State<HomePage> createState() => _HomePageState();
// }

// class _HomePageState extends State<HomePage> {
//   final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
//   String selectedCategory = 'business'; // default

//   final List<String> categories = [
//     'business',
//     'entertainment',
//     'general',
//     'health',
//     'science',
//     'sports',
//     'technology',
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return BlocProvider(
//       create: (context) {
//         final homeCubit = HomeCubit();
//         // homeCubit.getTopHeadlines();
//         // homeCubit.getRecommendationItems();
//         // return homeCubit;
//         homeCubit.getTopHeadlines(category: selectedCategory);
//         homeCubit.getRecommendationItems();
//         return homeCubit;
//       },
//       child: Scaffold(
//         key: _scaffoldKey,
//         appBar: AppBar(
//           title: Builder(
//             builder: (context) {
//               return DropdownButton<String>(
//                 value: selectedCategory,
//                 dropdownColor: Colors.blue,
//                 style: const TextStyle(color: Colors.white, fontSize: 18),
//                 underline: const SizedBox(),
//                 onChanged: (value) {
//                   if (value != null) {
//                     setState(() {
//                       selectedCategory = value;
//                     });
//                     final homeCubit = BlocProvider.of<HomeCubit>(context);
//                     // جلب الأخبار حسب الفئة الجديدة
//                     homeCubit.getTopHeadlines(category: selectedCategory);
//                     // تحديث التوصيات (لو عايزها نفس الفئة)
//                     homeCubit.getRecommendationItems(
//                         category: selectedCategory);
//                   }
//                 },
//                 items: categories
//                     .map((category) => DropdownMenuItem(
//                           value: category,
//                           child: Text(category),
//                         ))
//                     .toList(),
//               );
//             },
//           ),
//           leading: Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: AppBarButton(
//               iconData: Icons.menu,
//               onTap: () {
//                 _scaffoldKey.currentState!.openDrawer();
//               },
//             ),
//           ),
//           actions: [
//             AppBarButton(
//               iconData: Icons.search,
//               hasPaddingBetween: true,
//               onTap: () => Navigator.pushNamed(
//                 context,
//                 AppRoutes.search,
//               ),
//             ),
//             const SizedBox(width: 8),
//             AppBarButton(
//               iconData: Icons.notifications_none_rounded,
//               hasPaddingBetween: true,
//               onTap: () {},
//             ),
//             const SizedBox(width: 12),
//           ],
//         ),
//         drawer: const AppDrawer(),
//         body: SafeArea(
//           child: Builder(builder: (context) {
//             final homeCubit = BlocProvider.of<HomeCubit>(context);

//             return SingleChildScrollView(
//               child: Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 16.0),
//                 child: Column(
//                   children: [
//                     TitleHeadlineWidget(
//                       title: 'Breaking News',
//                       onTap: () {},
//                     ),
//                     SizedBox(
//                       height: 280,
//                       child: BlocBuilder<HomeCubit, HomeState>(
//                         bloc: homeCubit,
//                         buildWhen: (previous, current) =>
//                             current is TopHeadlinesLoading ||
//                             current is TopHeadlinesLoaded ||
//                             current is TopHeadlinesError,
//                         builder: (context, state) {
//                           if (state is TopHeadlinesLoading) {
//                             return const Center(
//                               child: CircularProgressIndicator.adaptive(),
//                             );
//                           } else if (state is TopHeadlinesLoaded) {
//                             final articles = state.articles;
//                             return CustomCarouselSlider(
//                               articles: articles ?? [],
//                             );
//                           } else if (state is TopHeadlinesError) {
//                             return Center(
//                               child: Text(state.message),
//                             );
//                           } else {
//                             return const SizedBox.shrink();
//                           }
//                         },
//                       ),
//                     ),
//                     const SizedBox(height: 16),
//                     TitleHeadlineWidget(
//                       title: 'Recommendation',
//                       onTap: () {},
//                     ),
//                     BlocBuilder<HomeCubit, HomeState>(
//                       bloc: homeCubit,
//                       buildWhen: (previous, current) =>
//                           current is RecommendedNewsLoaded ||
//                           current is RecommendedNewsLoading ||
//                           current is RecommendedNewsError,
//                       builder: (context, state) {
//                         if (state is RecommendedNewsLoading) {
//                           return const Center(
//                             child: CircularProgressIndicator.adaptive(),
//                           );
//                         } else if (state is RecommendedNewsLoaded) {
//                           final articles = state.articles;
//                           return RecommendationListWidget(
//                             articles: articles ?? [],
//                           );
//                         } else if (state is RecommendedNewsError) {
//                           return Center(
//                             child: Text(state.message),
//                           );
//                         } else {
//                           return const SizedBox.shrink();
//                         }
//                       },
//                     ),
//                   ],
//                 ),
//               ),
//             );
//           }),
//         ),
//       ),
//     );
//   }
// }



import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/utils/route/app_routes.dart';
import 'package:news_app/core/views/widgets/app_bar_button.dart';
import 'package:news_app/core/views/widgets/app_drawer.dart';
import 'package:news_app/features/home/cubit/home_cubit.dart';
import 'package:news_app/features/home/views/widgets/custom_carousel_slider.dart';
import 'package:news_app/features/home/views/widgets/recommendation_list_widget.dart';
import 'package:news_app/features/home/views/widgets/title_headline_widget.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  String selectedCategory = 'business';

  final List<String> categories = [
    'business',
    'entertainment',
    'general',
    'health',
    'science',
    'sports',
    'technology',
  ];

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) {
        final homeCubit = HomeCubit();
        homeCubit.getTopHeadlines(category: selectedCategory);
        homeCubit.getRecommendationItems();
        return homeCubit;
      },
      child: Scaffold(
        key: _scaffoldKey,
        backgroundColor: Colors.grey[50],
        appBar: AppBar(
          elevation: 0,
          backgroundColor: Colors.white,
          title: Builder(
            builder: (context) {
              return Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.blue.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: DropdownButton<String>(
                  value: selectedCategory,
                  dropdownColor: Colors.blue,
                  style: const TextStyle(
                    color: Colors.blue,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                  underline: const SizedBox(),
                  icon: const Icon(Icons.keyboard_arrow_down, color: Colors.blue),
                  borderRadius: BorderRadius.circular(12),
                  onChanged: (value) {
                    if (value != null) {
                      setState(() {
                        selectedCategory = value;
                      });
                      final homeCubit = BlocProvider.of<HomeCubit>(context);
                      homeCubit.getTopHeadlines(category: selectedCategory);
                      homeCubit.getRecommendationItems(category: selectedCategory);
                    }
                  },
                  items: categories
                      .map((category) => DropdownMenuItem(
                            value: category,
                            child: Text(
                              category.toUpperCase(),
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ))
                      .toList(),
                ),
              );
            },
          ),
          leading: Padding(
            padding: const EdgeInsets.all(8.0),
            child: AppBarButton(
              iconData: Icons.menu_rounded,
              onTap: () {
                _scaffoldKey.currentState!.openDrawer();
              },
            ),
          ),
          actions: [
            AppBarButton(
              iconData: Icons.search_rounded,
              hasPaddingBetween: true,
              onTap: () => Navigator.pushNamed(context, AppRoutes.search),
            ),
            const SizedBox(width: 8),
            AppBarButton(
              iconData: Icons.notifications_none_rounded,
              hasPaddingBetween: true,
              onTap: () {},
            ),
            const SizedBox(width: 16),
          ],
        ),
        drawer: const AppDrawer(),
        body: SafeArea(
          child: Builder(builder: (context) {
            final homeCubit = BlocProvider.of<HomeCubit>(context);

            return RefreshIndicator(
              onRefresh: () async {
                homeCubit.getTopHeadlines(category: selectedCategory);
                homeCubit.getRecommendationItems(category: selectedCategory);
              },
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: Column(
                  children: [
                    const SizedBox(height: 16),
                    // Breaking News Section
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: TitleHeadlineWidget(
                        title: 'Breaking News',
                        onTap: () {},
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      height: 280,
                      child: BlocBuilder<HomeCubit, HomeState>(
                        bloc: homeCubit,
                        buildWhen: (previous, current) =>
                            current is TopHeadlinesLoading ||
                            current is TopHeadlinesLoaded ||
                            current is TopHeadlinesError,
                        builder: (context, state) {
                          if (state is TopHeadlinesLoading) {
                            return Center(
                              child: CircularProgressIndicator(
                                color: Theme.of(context).primaryColor,
                              ),
                            );
                          } else if (state is TopHeadlinesLoaded) {
                            final articles = state.articles;
                            return CustomCarouselSlider(
                              articles: articles ?? [],
                            );
                          } else if (state is TopHeadlinesError) {
                            return Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.error_outline,
                                    size: 48,
                                    color: Colors.grey[400],
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    state.message,
                                    style: TextStyle(color: Colors.grey[600]),
                                  ),
                                ],
                              ),
                            );
                          } else {
                            return const SizedBox.shrink();
                          }
                        },
                      ),
                    ),
                    const SizedBox(height: 24),
                    // Recommendation Section
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: TitleHeadlineWidget(
                        title: 'Recommended for You',
                        onTap: () {},
                      ),
                    ),
                    const SizedBox(height: 12),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: BlocBuilder<HomeCubit, HomeState>(
                        bloc: homeCubit,
                        buildWhen: (previous, current) =>
                            current is RecommendedNewsLoaded ||
                            current is RecommendedNewsLoading ||
                            current is RecommendedNewsError,
                        builder: (context, state) {
                          if (state is RecommendedNewsLoading) {
                            return const Center(
                              child: Padding(
                                padding: EdgeInsets.all(32.0),
                                child: CircularProgressIndicator(),
                              ),
                            );
                          } else if (state is RecommendedNewsLoaded) {
                            final articles = state.articles;
                            return RecommendationListWidget(
                              articles: articles ?? [],
                            );
                          } else if (state is RecommendedNewsError) {
                            return Center(
                              child: Padding(
                                padding: const EdgeInsets.all(32.0),
                                child: Text(
                                  state.message,
                                  style: TextStyle(color: Colors.grey[600]),
                                ),
                              ),
                            );
                          } else {
                            return const SizedBox.shrink();
                          }
                        },
                      ),
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}