import 'package:flu_project/screen/widgets/uihelper.dart';
import 'package:flutter/material.dart';

class Callscreen extends StatelessWidget {
  var callcontent = [
    {
      "images":
          "https://imgs.search.brave.com/UX-yPN6Afe8byaxw_WhhJQnC4XCwtgJZR14X6W2xs08/rs:fit:500:0:1:0/g:ce/aHR0cHM6Ly9zdGF0/aWMudmVjdGVlenku/Y29tL3N5c3RlbS9y/ZXNvdXJjZXMvdGh1/bWJuYWlscy8wMjYv/NDA2Lzc0NS9zbWFs/bC9tYW4tdHJlbmR5/LXN3ZWF0ZXItc2Vy/aW91cy1zdHVkZW50/LWJhY2tncm91bmQt/cGVyc29uLW9yYW5n/ZS1lbW90aW9uLWNh/c3VhbC1mYXNoaW9u/LXBvcnRyYWl0LWhh/cHB5LXNtaWxlLXBo/b3RvLmpwZw",
      "names": "John Doe",
      "time": "10:30 AM",
    },
    {
      "images":
          "https://imgs.search.brave.com/D2TuzgPETWG313mvhxkVbiooO32mT_OA5xPj3F_QLmM/rs:fit:500:0:1:0/g:ce/aHR0cHM6Ly9tZWRp/YS5nZXR0eWltYWdl/cy5jb20vaWQvMTU0/MjU2NjEwOC9waG90/by95b3VuZy1idXNp/bmVzc21hbi1zbWls/aW5nLWF0LWNhbWVy/YS5qcGc_cz02MTJ4/NjEyJnc9MCZrPTIw/JmM9Y0RvVDlMZWxj/REFSbTNzeGNrNlVX/SUNnc1dqT1h0VWdY/ZzJCd2RxN1hOVT0",
      "names": "Brother",
      "time": "12:30 AM",
    },

    {
      "images":
          "https://imgs.search.brave.com/LfMBqGT8AgTy8aMweFBETn_kGUnx8AwVwSGs7S3L-Rw/rs:fit:500:0:1:0/g:ce/aHR0cHM6Ly9jb250/ZW50LnBleGVscy5j/b20vaW1hZ2VzL2Nh/bnZhL2FpLWdlbmVy/YXRlZC1hZC9vZmYt/dGhlbWUvY2xvc2Vf/dXBfb2ZfbW9kZXJu/X2JsdWVfc3VwZXJj/YXItZnVsbC5qcGc",
      "names": "Jonathan",
      "time": "2:30 AM",
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          SizedBox(height: 20),
          Row(
            children: [
              SizedBox(width: 20),
              Text("Recent", style: TextStyle(fontWeight: FontWeight.bold)),
              SizedBox(width: 250),
            ],
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: ListView.builder(
                itemCount: callcontent.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    leading: CircleAvatar(
                      radius: 30,
                      backgroundImage: NetworkImage(
                        callcontent[index]["images"].toString(),
                      ),
                    ),
                    title: Uihelper.Customtext(
                      text: callcontent[index]["names"].toString(),
                      height: 18,
                      fontweight: FontWeight.bold,
                    ),
                    subtitle: Uihelper.Customtext(
                      text: callcontent[index]["time"].toString(),
                      height: 14,
                    ),

                    trailing: IconButton(
                      onPressed: () {},
                      icon: Icon(Icons.call, color: Colors.blue),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
