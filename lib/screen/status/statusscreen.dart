import 'package:flutter/material.dart';

class StatusScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          ListTile(
            leading: CircleAvatar(
              backgroundImage: NetworkImage(
                "https://imgs.search.brave.com/UX-yPN6Afe8byaxw_WhhJQnC4XCwtgJZR14X6W2xs08/rs:fit:500:0:1:0/g:ce/aHR0cHM6Ly9zdGF0/aWMudmVjdGVlenku/Y29tL3N5c3RlbS9y/ZXNvdXJjZXMvdGh1/bWJuYWlscy8wMjYv/NDA2Lzc0NS9zbWFs/bC9tYW4tdHJlbmR5/LXN3ZWF0ZXItc2Vy/aW91cy1zdHVkZW50/LWJhY2tncm91bmQt/cGVyc29uLW9yYW5n/ZS1lbW90aW9uLWNh/c3VhbC1mYXNoaW9u/LXBvcnRyYWl0LWhh/cHB5LXNtaWxlLXBo/b3RvLmpwZw",
              ),
            ),
            title: Text(
              "My Status",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text("Tap to add status update"),
          ),
          SizedBox(height: 10),
          Row(
            children: [
              SizedBox(width: 10),
              Text(
                "Recent updates",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ],
          ),
          SizedBox(height: 10),
          ListTile(
            leading: CircleAvatar(
              radius: 30,
              backgroundImage: NetworkImage(
                "https://imgs.search.brave.com/NxjvZVnACTHtYpts_e-6P4Wz9BkbToK-bNdNxQEu3vM/rs:fit:500:0:1:0/g:ce/aHR0cHM6Ly9zdGF0/aWMudmVjdGVlenku/Y29tL3N5c3RlbS9y/ZXNvdXJjZXMvdGh1/bWJuYWlscy8wMTUv/MjA1Lzg5NC9zbWFs/bC9wb3J0cmFpdC1v/Zi15b3VuZy1zdHVk/ZW50LXRoYXQtc2l0/cy1pbi1jYWZlLWF0/LXJhaW55LWRheS1v/bmUtcGVyc29uLXBo/b3RvLmpwZw",
              ),
            ),
            title: Text(
              "John Doe",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text("Today, 10:30 AM"),
          ),
        ],
      ),
    );
  }
}
