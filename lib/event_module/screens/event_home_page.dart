import 'package:doit_app/db/db_models.dart';
import 'package:doit_app/event_module/screens/event_day_view.dart';
import 'package:doit_app/event_module/screens/event_month_view.dart';
import 'package:doit_app/event_module/screens/event_week_view.dart';
import 'package:doit_app/event_module/utils/event_bottom_sheet.dart';
import 'package:doit_app/event_module/utils/event_constants.dart';
import 'package:doit_app/event_module/widgets/event_empty_state.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

class EventHomePage extends StatefulWidget {
  const EventHomePage({super.key});

  @override
  State<EventHomePage> createState() => _EventHomePageState(); // ✅ FIXED
}

class _EventHomePageState
    extends
        State<EventHomePage> // ✅ FIXED
    with SingleTickerProviderStateMixin {
  Box<EventModel>? eventBox; // ✅ FIXED
  late final TabController _tabController;
  DateTime selectedDate = DateTime.now();
  bool hasError = false;
  String errorMessage = '';

  @override
  void initState() {
    super.initState();
    _initializeBox();
    _tabController = TabController(length: 3, vsync: this);
    _tabController.addListener(() {
      if (mounted) setState(() {});
    });
  }

  void _initializeBox() {
    try {
      eventBox = Hive.box<EventModel>('eventBox'); // ✅ FIXED
      print('✅ EventBox opened successfully');
    } catch (e) {
      setState(() {
        hasError = true;
        errorMessage = 'Failed to open event box: $e';
      });
      print('❌ Error opening eventBox: $e');
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _onDateChanged(DateTime newDate) {
    setState(() {
      selectedDate = newDate;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (hasError || eventBox == null) {
      return _buildErrorScreen();
    }

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: _buildAppBar(),
      body: TabBarView(
        controller: _tabController,
        children: [
          EventDayView(
            selectedDate: selectedDate,
            onDateChanged: _onDateChanged,
          ),
          EventWeekView(
            selectedDate: selectedDate,
            onDateChanged: _onDateChanged,
          ),
          EventMonthView(
            selectedDate: selectedDate,
            onDateChanged: _onDateChanged,
          ),
        ],
      ),
      floatingActionButton: _buildFAB(),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.menu, color: EventConstants.lightPinkColor),
        onPressed: () {},
      ),
      title: const Text(
        'My Events',
        style: TextStyle(
          color: EventConstants.lightPinkColor,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
      centerTitle: true,
      actions: [
        IconButton(
          icon: const Icon(Icons.search, color: EventConstants.lightPinkColor),
          onPressed: () {},
        ),
      ],
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(60),
        child: _buildTabBar(),
      ),
    );
  }

  Widget _buildTabBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      child: Container(
        height: 44,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(EventConstants.defaultRadius),
        ),
        child: TabBar(
          controller: _tabController,
          indicator: BoxDecoration(
            color: EventConstants.primaryColor,
            borderRadius: BorderRadius.circular(EventConstants.defaultRadius),
            border: Border.all(color: Colors.white, width: 1),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          labelColor: Colors.white,
          unselectedLabelColor: EventConstants.lightPinkColor,
          labelStyle: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
          indicatorSize: TabBarIndicatorSize.tab,
          dividerColor: Colors.transparent,
          tabs: const [
            Tab(icon: Icon(Icons.view_day, size: 18), text: "Day"),
            Tab(icon: Icon(Icons.view_week, size: 18), text: "Week"),
            Tab(icon: Icon(Icons.calendar_month, size: 18), text: "Month"),
          ],
        ),
      ),
    );
  }

  Widget _buildFAB() {
    return FloatingActionButton(
      onPressed: () {
        if (eventBox != null) {
          EventBottomSheet.showAddEventSheet(
            context,
            eventBox: eventBox!,
            initialDate: selectedDate,
          ).then((_) {
            if (mounted) setState(() {});
          });
        }
      },
      backgroundColor: EventConstants.primaryColor,
      foregroundColor: Colors.white,
      elevation: EventConstants.cardElevation,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
      child: const Icon(Icons.add),
    );
  }

  Widget _buildErrorScreen() {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text('My Events'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const EventEmptyState(
              icon: Icons.error_outline,
              title: 'Error Loading Events',
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: Text(
                errorMessage,
                style: TextStyle(fontSize: 14, color: Colors.grey[400]),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  hasError = false;
                  _initializeBox();
                });
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: EventConstants.primaryColor,
              ),
              child: const Text('Retry', style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }
}
