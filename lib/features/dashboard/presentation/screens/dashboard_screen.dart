import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/di/injection_container.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/features/dashboard/presentation/widgets/custom_floating_nav_bar.dart';
import 'package:sparko/features/home/presentation/pages/home_screen.dart';
import 'package:sparko/features/home/presentation/cubit/home_cubit.dart';
import 'package:sparko/features/profile/presentation/cubit/profile_cubit.dart';
import 'package:sparko/features/tasks/presentation/cubit/tasks_cubit.dart';
import 'package:sparko/features/tasks/presentation/pages/tasks_screen.dart';
import 'package:sparko/features/profile/presentation/pages/profile_screen.dart';
import 'package:sparko/features/dashboard/presentation/screens/achievements_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 0;
  late final HomeCubit _homeCubit;
  late final ProfileCubit _profileCubit;
  late final TasksCubit _tasksCubit;

  @override
  void initState() {
    super.initState();
    _homeCubit = sl<HomeCubit>()..loadHomeSummary();
    _profileCubit = sl<ProfileCubit>()..loadProfile();
    _tasksCubit = sl<TasksCubit>()..loadProgramsProgress();
  }

  @override
  void dispose() {
    _homeCubit.close();
    _profileCubit.close();
    _tasksCubit.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      BlocProvider<HomeCubit>.value(value: _homeCubit, child: const HomePage()),
      BlocProvider<TasksCubit>.value(
        value: _tasksCubit,
        child: TasksScreen(
          onTabChanged: (index) {
            setState(() {
              _selectedIndex = index;
            });
            if (index == 1) {
              _tasksCubit.loadProgramsProgress();
            }
          },
        ),
      ),
      const AchievementsScreen(),
      MultiBlocProvider(
        providers: [
          BlocProvider<ProfileCubit>.value(value: _profileCubit),
          BlocProvider<HomeCubit>.value(value: _homeCubit),
        ],
        child: const ProfileScreen(),
      ),
    ];

    return Scaffold(
      backgroundColor: AppColors.gray1,
      body: Stack(
        children: [
          // Current page view
          Positioned.fill(
            child: IndexedStack(index: _selectedIndex, children: pages),
          ),

          // Floating bottom navigation bar
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: EdgeInsets.only(bottom: 26.h),
              child: CustomFloatingNavBar(
                selectedIndex: _selectedIndex,
                onTabSelected: (index) {
                  setState(() {
                    _selectedIndex = index;
                  });
                  if (index == 1) {
                    _tasksCubit.loadProgramsProgress();
                  }
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
