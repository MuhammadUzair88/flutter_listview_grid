// import 'package:flutter/material.dart';

// class navigation extends StatefulWidget {
//   const navigation({super.key});

//   @override
//   State<navigation> createState() => _navigationState();
// }

// class _navigationState extends State<navigation> {
//   final formkey = GlobalKey<FormState>();
//   TextEditingController name = TextEditingController();
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Form(
//         key: formkey,
//         child: Column(
//           children: [
//             TextFormField(
//               validator: (value) {
//                 if (value == null || value.isEmpty) {
//                   return "Plz Give the value";
//                 }
//                 return null;
//               },
//               controller: name,
//               decoration: InputDecoration(
//                 labelText: "Name",
//                 border: OutlineInputBorder(),
//               ),
//             ),
//             ElevatedButton(
//               onPressed: () {
//                 if (formkey.currentState!.validate()) {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                       builder: (context) => secondscreen(Name: name.text),
//                     ),
//                   );
//                 }
//               },
//               child: Text("Navigate"),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class secondscreen extends StatelessWidget {
//   final String Name;

//   const secondscreen({super.key, required this.Name});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(body: Container(child: Text(Name)));
//   }
// }

import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

// Top-level MaterialApp
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: '/home',
      routes: {
        '/home': (context) => const NavigationScreen(),
        '/second': (context) => const SecondScreen(),
      },
    );
  }
}

class NavigationScreen extends StatefulWidget {
  const NavigationScreen({super.key});

  @override
  State<NavigationScreen> createState() => _NavigationScreenState();
}

class _NavigationScreenState extends State<NavigationScreen> {
  final formkey = GlobalKey<FormState>();
  final TextEditingController name = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Home')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: formkey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextFormField(
                controller: name,
                decoration: InputDecoration(
                  labelText: "Name",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter a name";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  if (formkey.currentState!.validate()) {
                    Navigator.of(context).pushNamed(
                      '/second',
                      arguments: {'name': name.text}, // ✅ Pass data correctly
                    );
                  }
                },
                child: const Text("Navigate"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class SecondScreen extends StatelessWidget {
  const SecondScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // ✅ Extract arguments safely
    final args = ModalRoute.of(context)!.settings.arguments as Map;
    final String name = args['name'];

    return Scaffold(
      appBar: AppBar(title: Text('Second Screen')),
      body: Center(
        child: Text('Hello, $name!', style: TextStyle(fontSize: 24)),
      ),
    );
  }
}
