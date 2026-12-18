import 'package:exam_app_elevate/config/di/di.dart';
import 'package:exam_app_elevate/core/widgets/app_bottom_nav_bar.dart';
import 'package:exam_app_elevate/features/exam/presentation/view/explore_view.dart';
import 'package:exam_app_elevate/features/exam/presentation/view/saved_results_view.dart';
import 'package:exam_app_elevate/features/exam/presentation/view_model/results_events.dart';
import 'package:exam_app_elevate/features/exam/presentation/view_model/results_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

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
    // Provided here, so tapping the results tab can reload the results.
    // It is outside the ValueListenableBuilder, so it is created only once
    return BlocProvider<ResultsViewModel>(
      create: (context) => getIt<ResultsViewModel>(),
      child: ValueListenableBuilder<int>(
        valueListenable: currentIndex,
        builder: (context, index, child) {
          return Scaffold(
            // Keeps every tab alive, so switching tabs does not reload them
            body: IndexedStack(
              index: index,
              children: const [
                ExploreView(),
                SavedResultsView(),
                SizedBox(), // TODO: ProfileView
              ],
            ),
            bottomNavigationBar: AppBottomNavBar(
              currentIndex: index,
              onTap: (value) {
                // Reload every time, a new exam may be saved since last time
                if (value == 1) {
                  context.read<ResultsViewModel>().onEvent(
                    GetSavedResultsEvent(),
                  );
                }
                currentIndex.value = value;
              },
            ),
          );
        },
      ),
    );
  }
}
