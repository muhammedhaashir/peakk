import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class Home extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.red, title: Text('welcome')),
      body: Padding(padding: const EdgeInsets.all(0.8),
      child: Column(children: [
            TextFormField(
              decoration: InputDecoration(
                hintText: 'id',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 10,),
            TextFormField(decoration: InputDecoration(hintText: 'password',border: OutlineInputBorder()),)
     ,    ElevatedButton(onPressed: (){}, child: Text("login")) ],
        ),
      ),
      
    );
  }
}
