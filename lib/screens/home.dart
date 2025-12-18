import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../widgets/grid.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.title});
  final String title;

  @override
  State<HomeScreen> createState() => HomeScreenState();
}

class HomeScreenState extends State<HomeScreen> {
  final String _name = "Test";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: ResponsiveScrollableGrid(
        padding: 10,
        spacing: 10,
        columnTemplate: {1: 400, 2: 800, 3: double.infinity},
        children: List.generate(10, (index) {
          return Container(
            height: 200,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: Colors.red,
            ),
            child: Center(
              child: Text(
                '$_name $index',
                style: TextStyle(color: Colors.white),
              ),
            ),
          );
        }),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.go('/detail'),
        tooltip: 'Details',
        child: const Icon(Icons.info),
      ),
    );
  }
}

// class HomeScreenState extends State<HomeScreen> {
//   final String _name = "Test";

//   @override
//   Widget build(BuildContext context) {
//     final screenWidth = MediaQuery.of(context).size.width;
//     const padding = 15.0;
//     const spacing = 20.0; // Wrap spacing
//     int columns;
//     if (screenWidth < 400) {
//       columns = 1;
//     } else if (screenWidth < 800) {
//       columns = 2;
//     } else {
//       columns = 3;
//     }
//     double widthFactor =
//         (screenWidth - ((spacing + (padding ~/ 5)) * (columns - 1))) /
//         screenWidth /
//         columns;

//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: Theme.of(context).colorScheme.inversePrimary,
//         title: Text(widget.title),
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(padding),
//         child: Wrap(
//           spacing: spacing,
//           runSpacing: spacing,
//           children: List.generate(10, (index) {
//             return FractionallySizedBox(
//               widthFactor: widthFactor, // 50% of the screen width
//               child: AspectRatio(
//                 aspectRatio: 1, // makes it square
//                 child: Container(
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(20),
//                     color: Colors.red,
//                   ),
//                   child: Center(
//                     child: Text(
//                       'Hello $_name $index',
//                       style: TextStyle(color: Colors.white),
//                     ),
//                   ),
//                 ),
//               ),
//             );
//           }),
//         ),
//       ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: () => context.go('/detail'),
//         tooltip: 'Details',
//         child: const Icon(Icons.info),
//       ),
//     );
//   }
// }
