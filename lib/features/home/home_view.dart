import 'package:exam_app_elevate/core/widgets/app_bottom_nav_bar.dart';
import 'package:exam_app_elevate/features/exam/presentation/view/explore_view.dart';
import 'package:exam_app_elevate/features/exam/presentation/view/saved_results_view.dart';
import 'package:flutter/material.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final currentIndex = ValueNotifier<int>(0);

  @override
  void dispose() {
    currentIndex.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<int>(
      valueListenable: currentIndex,
      builder: (context, index, child) {
        return Scaffold(
          // Keeps every tab alive, so switching tabs does not reload them
          body: IndexedStack(
            index: index,
            children: [
              const ExploreView(),
              // The results tab reloads by itself when it is selected
              SavedResultsView(isSelected: index == 1),
              const SizedBox(), // TODO: ProfileView
            ],
          ),
          bottomNavigationBar: AppBottomNavBar(
            currentIndex: index,
            onTap: (value) => currentIndex.value = value,
          ),
        );
      },
    );
  }
}
