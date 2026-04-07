import 'package:flutter/material.dart';

class ChatScreen extends StatelessWidget {
  var arrcontent = [
    {
      "images":
          "https://imgs.search.brave.com/UX-yPN6Afe8byaxw_WhhJQnC4XCwtgJZR14X6W2xs08/rs:fit:500:0:1:0/g:ce/aHR0cHM6Ly9zdGF0/aWMudmVjdGVlenku/Y29tL3N5c3RlbS9y/ZXNvdXJjZXMvdGh1/bWJuYWlscy8wMjYv/NDA2Lzc0NS9zbWFs/bC9tYW4tdHJlbmR5/LXN3ZWF0ZXItc2Vy/aW91cy1zdHVkZW50/LWJhY2tncm91bmQt/cGVyc29uLW9yYW5n/ZS1lbW90aW9uLWNh/c3VhbC1mYXNoaW9u/LXBvcnRyYWl0LWhh/cHB5LXNtaWxlLXBo/b3RvLmpwZw",
      "names": "John Doe",
      "message": "Hello, how are you?",
      "time": "10:30 AM",
      "msg": "2",
    },

    {
      "images":
          "https://imgs.search.brave.com/wc58ueVmuilLcV_HzzLvr5vPf0bMTKhOFm0-9wsD4e0/rs:fit:500:0:1:0/g:ce/aHR0cHM6Ly9pLnBp/bmltZy5jb20vb3Jp/Z2luYWxzL2ZlL2Yz/L2UwL2ZlZjNlMGUz/MmZiNzM0NTdlZTMx/MzI3MjBlZTIxODU4/LmpwZw",
      "names": "Jane Smith",
      "message": "Hey! Are you coming to the party?",
      "time": "11:15 AM",
      "msg": "5",
    },
    {
      "images":
          "https://imgs.search.brave.com/jd1Vu0uAzdC_hd12driyWDZupnt23ktkzQbaPeTmpi0/rs:fit:500:0:1:0/g:ce/aHR0cHM6Ly9tZWRp/YS5nZXR0eWltYWdl/cy5jb20vaWQvMTQ1/MDI2ODU1OC9waG90/by9zdW1tZXItc2Vs/ZmllLmpwZz9zPTYx/Mng2MTImdz0wJms9/MjAmYz1JaXZHUUlY/VjdwQ3VfdHIxMEkw/a2FEb3VVdElpX3BL/ek9ycUJfTkFHb0NB/PQ",
      "names": "samay sharma",
      "message": "byyye",
      "time": "12:05 AM",
      "msg": "5",
    },

    {
      "images":
          "https://imgs.search.brave.com/D2TuzgPETWG313mvhxkVbiooO32mT_OA5xPj3F_QLmM/rs:fit:500:0:1:0/g:ce/aHR0cHM6Ly9tZWRp/YS5nZXR0eWltYWdl/cy5jb20vaWQvMTU0/MjU2NjEwOC9waG90/by95b3VuZy1idXNp/bmVzc21hbi1zbWls/aW5nLWF0LWNhbWVy/YS5qcGc_cz02MTJ4/NjEyJnc9MCZrPTIw/JmM9Y0RvVDlMZWxj/REFSbTNzeGNrNlVX/SUNnc1dqT1h0VWdY/ZzJCd2RxN1hOVT0",
      "names": "Brother",
      "message": "Hello",
      "time": "10:30 AM",
      "msg": "2",
    },

    {
      "images":
          "https://imgs.search.brave.com/wc58ueVmuilLcV_HzzLvr5vPf0bMTKhOFm0-9wsD4e0/rs:fit:500:0:1:0/g:ce/aHR0cHM6Ly9pLnBp/bmltZy5jb20vb3Jp/Z2luYWxzL2ZlL2Yz/L2UwL2ZlZjNlMGUz/MmZiNzM0NTdlZTMx/MzI3MjBlZTIxODU4/LmpwZw",
      "names": "Jane Smith",
      "message": "Hey! Are you coming to the party?",
      "time": "11:15 AM",
      "msg": "5",
    },
    {
      "images":
          "https://imgs.search.brave.com/jd1Vu0uAzdC_hd12driyWDZupnt23ktkzQbaPeTmpi0/rs:fit:500:0:1:0/g:ce/aHR0cHM6Ly9tZWRp/YS5nZXR0eWltYWdl/cy5jb20vaWQvMTQ1/MDI2ODU1OC9waG90/by9zdW1tZXItc2Vs/ZmllLmpwZz9zPTYx/Mng2MTImdz0wJms9/MjAmYz1JaXZHUUlY/VjdwQ3VfdHIxMEkw/a2FEb3VVdElpX3BL/ek9ycUJfTkFHb0NB/PQ",
      "names": "samay sharma",
      "message": "byyye",
      "time": "12:05 AM",
      "msg": "5",
    },

    {
      "images":
          "https://imgs.search.brave.com/UX-yPN6Afe8byaxw_WhhJQnC4XCwtgJZR14X6W2xs08/rs:fit:500:0:1:0/g:ce/aHR0cHM6Ly9zdGF0/aWMudmVjdGVlenku/Y29tL3N5c3RlbS9y/ZXNvdXJjZXMvdGh1/bWJuYWlscy8wMjYv/NDA2Lzc0NS9zbWFs/bC9tYW4tdHJlbmR5/LXN3ZWF0ZXItc2Vy/aW91cy1zdHVkZW50/LWJhY2tncm91bmQt/cGVyc29uLW9yYW5n/ZS1lbW90aW9uLWNh/c3VhbC1mYXNoaW9u/LXBvcnRyYWl0LWhh/cHB5LXNtaWxlLXBo/b3RvLmpwZw",
      "names": "John Doe",
      "message": "Hello, how are you?",
      "time": "10:30 AM",
      "msg": "2",
    },

    {
      "images":
          "https://imgs.search.brave.com/wc58ueVmuilLcV_HzzLvr5vPf0bMTKhOFm0-9wsD4e0/rs:fit:500:0:1:0/g:ce/aHR0cHM6Ly9pLnBp/bmltZy5jb20vb3Jp/Z2luYWxzL2ZlL2Yz/L2UwL2ZlZjNlMGUz/MmZiNzM0NTdlZTMx/MzI3MjBlZTIxODU4/LmpwZw",
      "names": "Jane Smith",
      "message": "Hey! Are you coming to the party?",
      "time": "11:15 AM",
      "msg": "5",
    },
    {
      "images":
          "https://imgs.search.brave.com/jd1Vu0uAzdC_hd12driyWDZupnt23ktkzQbaPeTmpi0/rs:fit:500:0:1:0/g:ce/aHR0cHM6Ly9tZWRp/YS5nZXR0eWltYWdl/cy5jb20vaWQvMTQ1/MDI2ODU1OC9waG90/by9zdW1tZXItc2Vs/ZmllLmpwZz9zPTYx/Mng2MTImdz0wJms9/MjAmYz1JaXZHUUlY/VjdwQ3VfdHIxMEkw/a2FEb3VVdElpX3BL/ek9ycUJfTkFHb0NB/PQ",
      "names": "samay sharma",
      "message": "byyye",
      "time": "12:05 AM",
      "msg": "5",
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView.builder(
        itemCount: arrcontent.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: CircleAvatar(
              backgroundImage: NetworkImage(
                arrcontent[index]["images"].toString(),
              ),
            ),
            title: Text(
              arrcontent[index]["names"].toString(),
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text(arrcontent[index]["message"].toString()),
            trailing: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(arrcontent[index]["time"].toString()),
                CircleAvatar(
                  radius: 10,
                  child: Text(arrcontent[index]["msg"].toString()),
                ),
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: Icon(Icons.message),
      ),
    );
  }
}
