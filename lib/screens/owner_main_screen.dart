import 'package:flutter/material.dart';
import '../controllers/owner_dashboard_controller.dart';
import '../models/auth_models.dart';
import '../widgets/maison_bottom_nav.dart';
import '../widgets/maison_top_header.dart';
import 'analytics_tab.dart';
import 'overview_tab.dart';

class OwnerMainScreen extends StatefulWidget {
  final StaffUser? initialUser;

  const OwnerMainScreen({super.key, this.initialUser});

  @override
  State<OwnerMainScreen> createState() => _OwnerMainScreenState();
}

class _OwnerMainScreenState extends State<OwnerMainScreen> {
  final _controller = OwnerDashboardController();

  @override
  void initState() {
    super.initState();
    _controller.init(initialUser: widget.initialUser);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, _) {
            return Column(
              children: [
                MaisonTopHeader(user: _controller.user),
                Expanded(
                  child: _controller.currentTabIndex == 0
                      ? OverviewTab(controller: _controller)
                      : AnalyticsTab(controller: _controller),
                ),
                MaisonBottomNav(
                  currentIndex: _controller.currentTabIndex,
                  onTap: _controller.selectTab,
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}