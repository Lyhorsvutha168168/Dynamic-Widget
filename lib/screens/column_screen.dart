
import 'package:flutter/material.dart';

class ColumnScreen extends StatelessWidget {
  const ColumnScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.blue, title: Text("Demo Column")),
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 35),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Container(
              decoration: BoxDecoration(
                color: Colors.black12,
                border: Border.all(color: Colors.black, width: 2),
              ),
              width: double.infinity,
              child: Text(
                textAlign: TextAlign.center,
                "Header Title",
                style: TextStyle(fontSize: 24),
              ),
            ),
            Container(
              margin: EdgeInsets.only(top: 10),
              decoration: BoxDecoration(
                color: Colors.black12,
                border: Border.all(color: Colors.black, width: 2),
              ),
              width: double.infinity,
              child: Text(
                textAlign: TextAlign.center,
                "Information is an abstract concept that refers to knowledge or data that can inform or provide meaning. It encompasses facts about situations, people, events, and can be gained through investigation, study, or experience. In essence, information is the interpretation of data that can be sensed or abstracted",
                style: TextStyle(fontSize: 18),
              ),
            ),
            Container(
              margin: EdgeInsets.only(top: 10),
              decoration: BoxDecoration(
                color: Colors.black12,
                border: Border.all(color: Colors.black, width: 2),
              ),
              width: double.infinity,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Row(
                    children: [
                      Icon(Icons.star, color: Colors.amber),
                      Icon(Icons.star, color: Colors.amber),
                      Icon(Icons.star, color: Colors.amber),
                      Icon(Icons.star, color: Colors.amber),
                      Icon(Icons.star),
                    ],
                  ),
                  Text("170 Views"),
                ],
              ),
            ),
            Container(
              margin: EdgeInsets.only(top: 20),
              decoration: BoxDecoration(
                color: Colors.black12,
                border: Border.all(color: Colors.black, width: 2),
              ),
              width: double.infinity,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Column(
                    children: [
                      Icon(Icons.home),
                      Text("Home"),
                      Text("25 minutes"),
                    ],
                  ),
                  Column(
                    children: [
                      Icon(Icons.notification_add),
                      Text("Notification"),
                      Text("25 minutes"),
                    ],
                  ),
                  Column(
                    children: [
                      Icon(Icons.settings),
                      Text("Setting"),
                      Text("25 minutes"),
                    ],
                  ),
                ],
              ),
            ),
            // RIGHT SIDE IMAGE
            Expanded(
              flex: 1,
              child: Image.asset(
                "assets/images/strawerry.png",
                fit: BoxFit.cover,
                height: 300,
              ),
            ),
          ],

        ),
      ),
    );
  }
}
