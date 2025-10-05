import 'package:flutter/material.dart';
import 'package:geoabsensi/core/helpers/util.dart';

import 'package:get/get.dart';

import 'controllers/history.controller.dart';

import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:intl/intl.dart';

class HistoryScreen extends GetView<HistoryController> {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return HistoryTabScreen();

    return Scaffold(
      appBar: AppBar(
        title: const Text('HistoryScreen'),
        centerTitle: true,
      ),
      body: Center(
        child: Text(
          'HistoryScreen is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}

class HistoryTabScreen extends StatefulWidget {
  const HistoryTabScreen({super.key});

  @override
  State<HistoryTabScreen> createState() => _HistoryTabScreenState();
}

class _HistoryTabScreenState extends State<HistoryTabScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  DateTimeRange? _selectedRange;

  final List<String> tabs = ['Break', 'Overtime', 'Offday', 'Trip', 'Visit'];

  final Map<String, IconData> icons = {
    'Break': LucideIcons.coffee,
    'Overtime': LucideIcons.clock,
    'Offday': LucideIcons.bed,
    'Trip': LucideIcons.car,
    'Visit': LucideIcons.mapPin,
  };

  final Map<String, Color> colors = {
    'Break': Colors.orange,
    'Overtime': Colors.blue,
    'Offday': Colors.grey,
    'Trip': Colors.green,
    'Visit': Colors.purple,
  };

  List<HistoryItem> allData = [];

  var historyController = Get.put(HistoryController());

  @override
  void initState() {
    _tabController = TabController(length: tabs.length, vsync: this);

    historyController.breakTimeHistoryList.listen((onData) {
      for (var item in historyController.breakTimeHistoryList.value) {
        var historyItem = HistoryItem(
            type: 'Break',
            date: DateTime.parse(item.date!),
            time:
                '${item.startTimeDateTime!.hourMinuteString} - ${item.endTimeDateTime!.hourMinuteString}');
//
        allData.add(historyItem);
      }

      allData = util.removeDuplicatesByKeys<HistoryItem>(
          allData, (item) => '${item.type}_${item.date}_${item.time}');

      setState(() {});
    });

    historyController.overTimeHistoryList.listen((onData) {
      for (var item in historyController.overTimeHistoryList.value) {
        var historyItem = HistoryItem(
            type: 'Overtime',
            date: DateTime.parse(item.date!),
            time:
                '${item.startTimeDateTime!.hourMinuteString} - ${item.endTimeDateTime!.hourMinuteString}');

        allData.add(historyItem);
      }

      allData = util.removeDuplicatesByKeys<HistoryItem>(
          allData, (item) => '${item.type}_${item.date}_${item.time}');

      setState(() {});
    });

    historyController.offDayHistoryList.listen((onData) {
      for (var item in historyController.offDayHistoryList.value) {
        var historyItem = HistoryItem(
            type: 'Offday',
            date: DateTime.parse(item.date!),
            time:
                '${item.startDateDateTime!.dateMonthHuman} - ${item.endDateDateTime!.dateMonthHuman}');

        allData.add(historyItem);
      }

      allData = util.removeDuplicatesByKeys<HistoryItem>(
          allData, (item) => '${item.type}_${item.date}_${item.time}');

      setState(() {});
    });

    historyController.tripHistoryList.listen((onData) {
      for (var item in historyController.tripHistoryList.value) {
        var historyItem = HistoryItem(
            type: 'Trip',
            date: DateTime.parse(item.date!),
            time:
                '${item.startDateDateTime!.dateMonthHuman} - ${item.endDateDateTime!.dateMonthHuman}');

        allData.add(historyItem);
      }

      allData = util.removeDuplicatesByKeys<HistoryItem>(
          allData, (item) => '${item.type}_${item.date}_${item.time}');

      setState(() {});
    });

    historyController.visitHistoryList.listen((onData) {
      for (var item in historyController.visitHistoryList.value) {
        var historyItem = HistoryItem(
            type: 'Visit',
            date: DateTime.parse(item.date!),
            time: '${item.checkInTimeDateTime!.hourMinuteString}');

        allData.add(historyItem);
      }

      allData = util.removeDuplicatesByKeys<HistoryItem>(
          allData, (item) => '${item.type}_${item.date}_${item.time}');

      setState(() {});
    });

    super.initState();
  }

  void _pickDateRange() async {
    final picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2024),
      lastDate: DateTime(2026),
      initialDateRange: _selectedRange,
    );

    if (picked != null) {
      setState(() {
        _selectedRange = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final selectedTab = tabs[_tabController.index];

    final filteredData = allData.where((item) {
      final matchTab = item.type == selectedTab;
      final matchDate = _selectedRange == null ||
          (item.date.isAfter(
                  _selectedRange!.start.subtract(const Duration(days: 1))) &&
              item.date
                  .isBefore(_selectedRange!.end.add(const Duration(days: 1))));
      return matchTab && matchDate;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        leading: BackButton(
          onPressed: () {
            Get.back();
          },
        ),
      ),
      // backgroundColor: Colors.grey[100],
      body: SafeArea(
        child: Column(
          children: [
            // Tabs
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Row(
                children: [
                  Expanded(
                    child: TabBar(
                      controller: _tabController,
                      isScrollable: true,
                      labelColor: Colors.black,
                      unselectedLabelColor: Colors.grey,
                      indicatorColor: Theme.of(context).primaryColor,
                      onTap: (_) => setState(() {}),
                      tabs: tabs.map((e) => Tab(text: e)).toList(),
                    ),
                  ),
                  // IconButton(
                  //   onPressed: _pickDateRange,
                  //   icon: const Icon(Icons.filter_alt_outlined),
                  //   tooltip: 'Filter date range',
                  // )
                ],
              ),
            ),

            if (_selectedRange != null)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Row(
                  children: [
                    Text(
                      '${DateFormat('dd MMM').format(_selectedRange!.start)} - ${DateFormat('dd MMM yyyy').format(_selectedRange!.end)}',
                      style: const TextStyle(color: Colors.black54),
                    ),
                    const Spacer(),
                    TextButton(
                      onPressed: () {
                        setState(() {
                          _selectedRange = null;
                        });
                      },
                      child: const Text('Clear'),
                    )
                  ],
                ),
              ),

            const SizedBox(height: 4),

            // List
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: filteredData.isEmpty
                    ? const Center(child: Text("No history found."))
                    : ListView.separated(
                        itemCount: filteredData.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 12),
                        itemBuilder: (context, index) {
                          final item = filteredData[index];
                          final icon = icons[item.type]!;
                          final color = colors[item.type]!;
                          return Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.05),
                                  blurRadius: 6,
                                  offset: const Offset(0, 3),
                                ),
                              ],
                            ),
                            child: Row(
                              children: [
                                CircleAvatar(
                                  backgroundColor: color.withOpacity(0.2),
                                  child: Icon(icon, color: color),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(item.type,
                                          style: const TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 16)),
                                      const SizedBox(height: 4),
                                      Text(
                                          DateFormat('EEE, dd MMM yyyy')
                                              .format(item.date),
                                          style: const TextStyle(
                                              color: Colors.grey)),
                                      Text(item.time,
                                          style: const TextStyle(
                                              color: Colors.grey,
                                              fontSize: 13)),
                                    ],
                                  ),
                                ),
                                // const Icon(Icons.chevron_right,
                                //     color: Colors.grey),
                              ],
                            ),
                          );
                        },
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class HistoryItem {
  final String type;
  final DateTime date;
  final String time;

  HistoryItem({required this.type, required this.date, required this.time});
}
