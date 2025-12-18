import 'package:flutter/material.dart';
/*
 * This Source Code Form is subject to the terms of the Mozilla Public
 * License, v. 2.0. If a copy of the MPL was not distributed with this
 * file, You can obtain one at https://mozilla.org/MPL/2.0/.
 */

/// A responsive grid widget that automatically adjusts the number of columns
/// based on the available container width.
///
/// The [ResponsiveScrollableGrid] lays out its [children] using a [Wrap] widget
/// inside a [SingleChildScrollView]. It calculates the width of every child
/// dynamically to ensure they fit perfectly within the calculated column count,
/// accounting for the specified [padding] and [spacing].
///
/// ### How [columnTemplate] works:
/// The [columnTemplate] map defines your breakpoints. The key is the **number of columns**,
/// and the value is the **maximum width** for that column count.
///
/// The widget sorts the map and iterates through it:
/// * If the current screen width is **less than** the value, it uses that key (column count).
/// * If the screen width is larger than all defined values, it uses the column count
///     of the largest entry.
///
/// ### Example:
/// ```dart
/// ResponsiveScrollableGrid(
///   spacing: 20,
///   // 1 col if width < 600px
///   // 2 cols if width < 900px
///   // 3 cols for anything larger
///   columnTemplate: const {1: 600, 2: 900, 3: double.infinity},
///   children: [
///     MyCardWidget(),
///     MyCardWidget(),
///     MyCardWidget(),
///   ],
/// )
/// ```

class ResponsiveScrollableGrid extends StatelessWidget {
  const ResponsiveScrollableGrid({
    super.key,
    this.padding = 15.0,
    this.spacing = 20.0,
    // default: 1 col under 600px, 2 cols under 900px, else 3 cols
    this.columnTemplate = const {1: 600, 2: 900, 3: double.infinity},
    required this.children,
  });

  final double padding;
  final double spacing;

  /// {number of columns : avaliable max width} like media query breakpoints
  final Map<int, double> columnTemplate;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final containerWidth = constraints.maxWidth;
        // get the actual available width by subtracting padding from the available width
        final usableContainerWidth = containerWidth - (padding * 2);

        // sort the grid template by width
        var sortedEntries = columnTemplate.entries.toList()
          ..sort((a, b) => a.value.compareTo(b.value));

        // default column count
        int columns = sortedEntries.first.key;

        // find the column count based on the container width
        for (var entry in sortedEntries) {
          if (containerWidth < entry.value) {
            columns = entry.key;
            break;
          }
          // update columns to the current entry when we exceed the specific width
          columns = entry.key;
        }

        debugPrint("columns: $columns, usableWidth: $usableContainerWidth");

        // calculate item width
        // total spacing per item
        final totalSpacing = (columns - 1) * spacing;
        // final per item width
        final itemWidth = (usableContainerWidth - totalSpacing) / columns;

        // calculate the width factor between 0 and 1
        final double widthFactor = itemWidth / usableContainerWidth;

        return SingleChildScrollView(
          padding: EdgeInsets.all(padding),
          child: Wrap(
            spacing: spacing,
            runSpacing: spacing,
            alignment: WrapAlignment.start,
            children: children
                .map(
                  (child) => FractionallySizedBox(
                    widthFactor: widthFactor,
                    child: child,
                  ),
                )
                .toList(),
          ),
        );
      },
    );
  }
}
