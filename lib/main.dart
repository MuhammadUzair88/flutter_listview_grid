import 'package:flutter/material.dart';
// import 'package:flutter_listview_grid/gridview.dart';
import 'package:flutter_listview_grid/navigation.dart';

void main() {
  runApp(MyApp());
}

class Item {
  String? name;
  int? quantity;
  double? price;

  Item(this.name, this.quantity, this.price);
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final List<Item> items = [
    Item("shirt", 12, 12.3),
    Item("shirt", 12, 12.3),
    Item("shirt", 12, 12.3),
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: navigation(),
      // Scaffold(
      //   body: ListView.builder(
      //     itemCount: items.length,
      //     itemBuilder: (context, index) {
      //       final item = items[index];
      //       return ListTile(
      //         leading: Text(item.name.toString()),
      //         trailing: IconButton(
      //           onPressed: () {
      //             setState(() {
      //               items.removeAt(index); // ✅ Now triggers UI update
      //             });
      //           },
      //           icon: Icon(Icons.delete),
      //         ),
      //         title: Text(item.price.toString()),
      //         subtitle: Text(item.quantity.toString()),
      //       );
      //     },
      //   ),
      // ),
    );
  }
}

// import 'package:flutter/material.dart';

// void main() {
//   runApp(MyApp());
// }

// class MyApp extends StatelessWidget {
//   MyApp({super.key});

//   final List<String> items = ["item1", "item2", "item3"];
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       home: Scaffold(
//         body: ListView(
//           children: [
//             for (int i = 0; i < items.length; i++)
//               ListTile(title: Text(items[i])),
//           ],
//         ),
//       ),
//     );
//   }
// }

// // ListView.builder(
// //           itemCount: items.length,
// //           itemBuilder: (context, index) {
// //             return ListTile(title: Text(items[index]));
// //           },
// //         ),
