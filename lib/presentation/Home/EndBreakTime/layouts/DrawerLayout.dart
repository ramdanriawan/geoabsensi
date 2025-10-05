import 'package:flutter/material.dart';
import 'package:geoabsensi/infrastructure/theme/sizing.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:responsive_grid_list/responsive_grid_list.dart';

class DrawerLayout {
  DrawerLayout();

  Widget? getDrawer() {
    return Drawer(
      child: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: Sizing.h60px,
            ),
            ResponsiveGridList(
              horizontalGridSpacing: 5,
              // Horizontal space between grid items
              verticalGridSpacing: 5,
              // Vertical space between grid items
              horizontalGridMargin: 0,
              // Horizontal space around the grid
              verticalGridMargin: 0,
              // Vertical space around the grid
              minItemWidth: 1.0,
              // The minimum item width (can be smaller, if the layout constraints are smaller)
              minItemsPerRow: 1,
              // The minimum items to show in a single row. Takes precedence over minItemWidth
              maxItemsPerRow: 1,
              // The maximum items to show in a single row. Can be useful on large screens
              listViewBuilderOptions: ListViewBuilderOptions(
                  shrinkWrap: true,
                  primary: false,
                  scrollDirection: Axis.vertical),
              // Options that are getting passed to the ListView.builder() function
              children: [1, 2, 3, 4, 5, 6].map((e) {
                return ListTile(
                  leading: const Icon(FontAwesomeIcons.gear),
                  title: Text("security".tr),
                );
              }).toList(), // The list of widgets in the list
            ),
          ],
        ),
      ),
    );
  }
}
