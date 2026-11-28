import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class Login extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 0, 0, 255),
        title: Text('login screen'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(8.0),

          child: Container(
            width: 500,
            height: 300,
            decoration: BoxDecoration(
              shape: BoxShape.rectangle,
              borderRadius: BorderRadius.circular(10),
              color: Colors.amber,
              boxShadow: [
                BoxShadow(
                  blurRadius: 24,
                  color: Colors.black,
                  offset: Offset(-10, 10),
                ),
              ],
              gradient: LinearGradient(
                colors: [
                  const Color.fromARGB(255, 2, 25, 43),
                  const Color.fromARGB(255, 7, 68, 249),
                ],
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: const Color.fromARGB(255, 247, 207, 128),
                  ),
                  child: Icon(Icons.person),
                ),
                SizedBox(height: 20),
                SizedBox(
                  width: 300,
                  child: TextFormField(
                    decoration: InputDecoration(
                      fillColor: Colors.amber,
                      filled: true,
                      hintText: 'username',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 10),
                SizedBox(
                  width: 300,
                  child: TextFormField(
                    decoration: InputDecoration(
                      fillColor: Colors.amber,
                      filled: true,
                      hintText: 'password',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 10),
                ElevatedButton(onPressed: () {},style: ElevatedButton.styleFrom(backgroundColor: Colors.red), child: Text("submit")),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
