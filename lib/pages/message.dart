import 'package:flutter/material.dart';
import 'chat_page.dart';

class MessagePage extends StatefulWidget {
  const MessagePage({super.key});

  @override
  State<MessagePage> createState() => _MessagePageState();
}

class _MessagePageState extends State<MessagePage> {
  List<bool> show = List.generate(10, (_) => false);

  // 🔥 USER NAMES
  List<String> userNames = [
    "Alex",
    "Jamie",
    "Chris",
    "Taylor",
    "Jordan",
    "Morgan",
    "Casey",
    "Riley",
    "Avery",
    "Drew",
  ];

  // 🔥 USER MESSAGES
  Map<int, List<String>> messages = {
    0: ["Hi!", "How are you?"],
    1: ["Are you coming?", "Let's go later"],
    2: ["Assignment done?", "Send pls 😭"],
    3: ["Good morning!"],
    4: ["Game later?"],
    5: ["Hello 👋"],
    6: ["Check this out!"],
    7: ["Meeting at 5"],
    8: ["Busy ka?"],
    9: ["See you tomorrow!"]
  };

  @override
  void initState() {
    super.initState();

    for (int i = 0; i < show.length; i++) {
      Future.delayed(Duration(milliseconds: 100 * i), () {
        setState(() => show[i] = true);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // 🔥 HEADER
        const Padding(
          padding: EdgeInsets.all(16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Messages",
                  style: TextStyle(
                      fontSize: 28, fontWeight: FontWeight.bold)),
              Icon(Icons.edit),
            ],
          ),
        ),

        // 🔍 SEARCH
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: TextField(
            decoration: InputDecoration(
              hintText: "Search messages...",
              prefixIcon: const Icon(Icons.search),
              filled: true,
              fillColor: Colors.grey.shade200,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ),

        const SizedBox(height: 10),

        // 📩 MESSAGE LIST
        Expanded(
          child: ListView.builder(
            itemCount: messages.length,
            itemBuilder: (context, index) {
              return AnimatedSlide(
                offset: show[index] ? Offset.zero : const Offset(1, 0),
                duration: const Duration(milliseconds: 300),
                child: AnimatedOpacity(
                  opacity: show[index] ? 1 : 0,
                  duration: const Duration(milliseconds: 300),
                  child: messageTile(index),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  // 🔥 MESSAGE TILE
  Widget messageTile(int index) {
    String lastMessage = messages[index]!.last;

    return GestureDetector(
      onTap: () async {
        final updatedMessages = await Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ChatPage(
              index: index,
              name: userNames[index],
              messages: messages[index]!,
            ),
          ),
        );

        if (updatedMessages != null) {
          setState(() {
            messages[index] = updatedMessages;
          });
        }
      },
      child: Hero(
        tag: "user_$index",
        child: Material(
          color: Colors.transparent,
          child: Container(
            margin:
                const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Row(
              children: [
                const CircleAvatar(child: Icon(Icons.person)),
                const SizedBox(width: 10),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(userNames[index],
                          style: const TextStyle(
                              fontWeight: FontWeight.bold)),
                      Text(lastMessage,
                          overflow: TextOverflow.ellipsis),
                    ],
                  ),
                ),

                const Text("2:45 PM",
                    style: TextStyle(fontSize: 12))
              ],
            ),
          ),
        ),
      ),
    );
  }
}