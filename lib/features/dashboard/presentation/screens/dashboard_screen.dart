import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import 'package:grocify/core/widgets/grocify_app_bar.dart';
import 'package:grocify/features/dashboard/presentation/widgets/dashboard_header.dart';
import 'package:grocify/features/dashboard/presentation/widgets/dashboard_overview_section.dart';
import 'package:grocify/features/dashboard/presentation/bloc/dashboard_overview_bloc.dart';
import 'package:grocify/features/dashboard/presentation/bloc/dashboard_overview_event.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const GrocifyAppBar(),
      body: RefreshIndicator(
        onRefresh: () async {
          context.read<DashboardOverviewBloc>().add(
            const RefreshDashboardOverview(),
          );
        },
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.fromLTRB(14.w, 12.h, 14.w, 24.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const DashboardHeader(),
              SizedBox(height: 20.h),
              DashboardOverviewSection(
                onViewHistory: () {
                  context.goNamed('history');
                },
                onOpenList: (listId) {
                  final dashboardState = context
                      .read<DashboardOverviewBloc>()
                      .state;

                  final matching = dashboardState.recentLists.where(
                    (overview) => overview.list.id == listId,
                  );

                  if (matching.isEmpty) return;

                  final list = matching.first.list;

                  context.pushNamed(
                    'shopping-list-detail',
                    pathParameters: {'listId': list.id},
                    extra: list,
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
