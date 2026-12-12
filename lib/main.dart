import 'package:flutter/material.dart';
<<<<<<< HEAD
import 'core/network/dio_client.dart';
import 'core/theme/app_theme.dart';
import 'core/widgets/maison_app_bar.dart';
import 'core/widgets/maison_bottom_nav.dart';
import 'features/auth/data/datasources/auth_remote_datasource.dart';
import 'features/auth/data/repositories/auth_repository_impl.dart';
import 'features/auth/domain/entities/staff_member.dart';
import 'features/bookings/data/datasources/bookings_remote_datasource.dart';
import 'features/bookings/data/repositories/booking_repository_impl.dart';
import 'features/bookings/presentation/pages/booking_detail_page.dart';
import 'features/bookings/presentation/pages/booking_form_page.dart';
import 'features/bookings/presentation/pages/bookings_list_page.dart';
import 'features/floor_plan/data/datasources/floor_plan_remote_datasource.dart';
import 'features/floor_plan/data/repositories/floor_plan_repository_impl.dart';
import 'features/floor_plan/presentation/pages/floor_plan_page.dart';
import 'features/orders/data/datasources/orders_remote_datasource.dart';
import 'features/orders/data/repositories/order_repository_impl.dart';
import 'features/orders/presentation/pages/order_detail_page.dart';
import 'features/orders/presentation/pages/orders_list_page.dart';
import 'features/shift/data/datasources/shift_remote_datasource.dart';
import 'features/shift/data/repositories/shift_repository_impl.dart';
import 'features/shift/presentation/pages/shift_page.dart';
=======
import 'core/theme/maison_theme.dart';
import 'screens/login_screen.dart';
>>>>>>> origin/main

void main() {
  runApp(const MaisonApp());
}

<<<<<<< HEAD
class MaisonApp extends StatefulWidget {
  const MaisonApp({super.key});

  @override
  State<MaisonApp> createState() => _MaisonAppState();
}

class _MaisonAppState extends State<MaisonApp> {
  final GlobalKey<NavigatorState> _navigatorKey = GlobalKey<NavigatorState>();
  final DioClient _client = DioClient();
  late final AuthRepositoryImpl _authRepo;
  late final ShiftRepositoryImpl _shiftRepo;
  late final BookingsRepositoryImpl _bookingsRepo;
  late final FloorPlanRepositoryImpl _floorPlanRepo;
  late final OrdersRepositoryImpl _ordersRepo;

  StaffMember _staff = StaffMember.empty();
  int _navIndex = 0;

  @override
  void initState() {
    super.initState();
    _authRepo = AuthRepositoryImpl(
      remote: AuthRemoteDataSource(_client),
      client: _client,
    );
    _shiftRepo = ShiftRepositoryImpl(ShiftRemoteDataSource(_client));
    _bookingsRepo = BookingsRepositoryImpl(BookingsRemoteDataSource(_client));
    _floorPlanRepo = FloorPlanRepositoryImpl(FloorPlanRemoteDataSource(_client));
    _ordersRepo = OrdersRepositoryImpl(OrdersRemoteDataSource(_client));
    _loadStaff();
  }

  Future<void> _loadStaff() async {
    final member = await _authRepo.getCurrentStaff();
    if (mounted) setState(() => _staff = member);
  }

  Future<void> _openBookingForm() async {
    final created = await _navigatorKey.currentState!.push<bool>(
      MaterialPageRoute(
        builder: (_) => BookingFormPage(repository: _bookingsRepo),
      ),
    );
    if (created == true && mounted) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      ShiftPage(
        repository: _shiftRepo,
        onCreateBooking: _openBookingForm,
        onCreateOrder: () => setState(() => _navIndex = 3),
        onOpenFloorPlan: () => setState(() => _navIndex = 2),
        onOpenBookings: () => setState(() => _navIndex = 1),
      ),
      BookingsListPage(
        repository: _bookingsRepo,
        onCreateTap: _openBookingForm,
        onOpenBooking: (booking) async {
          final changed = await _navigatorKey.currentState!.push<bool>(
            MaterialPageRoute(
              builder: (_) => BookingDetailPage(
                booking: booking,
                repository: _bookingsRepo,
                onEdit: () async {
                  final edited = await _navigatorKey.currentState!.push<bool>(
                    MaterialPageRoute(
                      builder: (_) => BookingFormPage(
                        repository: _bookingsRepo,
                        existingBooking: booking,
                      ),
                    ),
                  );
                  if (edited == true && mounted) {
                    _navigatorKey.currentState!.pop(true);
                  }
                },
              ),
            ),
          );
          if (changed == true && mounted) {
            setState(() {});
          }
        },
      ),
      FloorPlanPage(repository: _floorPlanRepo),
      OrdersListPage(
        repository: _ordersRepo,
        onOpenOrder: (order) => _navigatorKey.currentState!.push(
          MaterialPageRoute(
            builder: (_) => OrderDetailPage(
              order: order,
              repository: _ordersRepo,
            ),
          ),
        ),
      ),
    ];

    return MaterialApp(
      navigatorKey: _navigatorKey,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: Scaffold(
        appBar: MaisonAppBar(
          staffName: _staff.fullName,
          staffRole: _staff.role,
        ),
        body: pages[_navIndex],
        bottomNavigationBar: MaisonBottomNav(
          currentIndex: _navIndex,
          onTap: (i) => setState(() => _navIndex = i),
        ),
      ),
    );
  }
}
=======
class MaisonApp extends StatelessWidget {
  const MaisonApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MAISON',
      debugShowCheckedModeBanner: false,
      theme: MaisonTheme.lightTheme,
      home: const LoginScreen(),
    );
  }
}
>>>>>>> origin/main
