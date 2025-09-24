import 'package:flutter/material.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({Key? key}) : super(key: key);

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> with SingleTickerProviderStateMixin {
  final Color mainBlue = const Color(0xFF2563C8);

  List<Map<String, String>> history = [
    {"type": "Sign → Text", "content": "Hello"},
    {"type": "Speech → Text", "content": "Good Morning"},
    {"type": "Text → Sign", "content": "Thank You"},
    {"type": "Sign → Voice", "content": "Yes"},
    {"type": "Speech → Text", "content": "Where are you?"},
  ];

  Map<String, IconData> typeIcons = {
    "Sign → Text": Icons.gesture,
    "Speech → Text": Icons.mic,
    "Text → Sign": Icons.text_fields,
    "Sign → Voice": Icons.record_voice_over,
  };

  Map<String, Color> typeColors = {
    "Sign → Text": Colors.orange,
    "Speech → Text": Colors.teal,
    "Text → Sign": Colors.purple,
    "Sign → Voice": Colors.green,
  };

  void clearHistory() {
    if (history.isNotEmpty) {
      setState(() => history.clear());
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("History cleared."), duration: Duration(seconds: 2)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF8F9FB),
      appBar: AppBar(
        backgroundColor: mainBlue,
        title: Text("History", style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            icon: Icon(Icons.delete_forever, color: Colors.white),
            onPressed: clearHistory,
            tooltip: "Clear all history",
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: history.isEmpty
            ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.history, size: 54, color: mainBlue.withOpacity(0.25)),
                    SizedBox(height: 18),
                    Text(
                      "No history yet",
                      style: TextStyle(fontSize: 22, fontWeight: FontWeight.w500, color: mainBlue.withOpacity(0.7)),
                    ),
                    SizedBox(height: 6),
                    Text(
                      "Start translating to see your recent activity here.",
                      style: TextStyle(fontSize: 16, color: Colors.black45),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              )
            : ListView.builder(
                itemCount: history.length,
                itemBuilder: (context, index) {
                  final item = history[index];
                  final type = item["type"]!;
                  final color = typeColors[type] ?? mainBlue;
                  final icon = typeIcons[type] ?? Icons.history;

                  return Dismissible(
                    key: UniqueKey(),
                    background: Container(
                      margin: EdgeInsets.only(bottom: 14),
                      padding: EdgeInsets.only(left: 24),
                      alignment: Alignment.centerLeft,
                      decoration: BoxDecoration(
                        color: Colors.redAccent.withOpacity(0.85),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Icon(Icons.delete, color: Colors.white, size: 28),
                    ),
                    direction: DismissDirection.startToEnd,
                    onDismissed: (direction) {
                      final removedItem = item;
                      setState(() {
                        history.removeAt(index);
                      });
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("Deleted \"${removedItem["content"]}\""),
                          action: SnackBarAction(
                            label: "UNDO",
                            textColor: mainBlue,
                            onPressed: () {
                              setState(() {
                                history.insert(index, removedItem);
                              });
                            },
                          ),
                          duration: Duration(seconds: 3),
                        ),
                      );
                    },
                    child: AnimatedContainer(
                      duration: Duration(milliseconds: 350),
                      curve: Curves.easeInOut,
                      margin: EdgeInsets.only(bottom: 14),
                      padding: EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        boxShadow: [
                          BoxShadow(
                            color: color.withOpacity(0.10),
                            blurRadius: 8,
                            offset: Offset(0, 4),
                          )
                        ],
                      ),
                      child: Row(
                        children: [
                          CircleAvatar(
                            backgroundColor: color.withOpacity(0.15),
                            child: Icon(icon, color: color, size: 26),
                            radius: 26,
                          ),
                          SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(type,
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: color,
                                        fontSize: 15)),
                                SizedBox(height: 4),
                                Text(item["content"]!,
                                    style: TextStyle(
                                        color: Colors.black87, fontSize: 16)),
                              ],
                            ),
                          ),
                          Icon(Icons.arrow_forward_ios, size: 15, color: Colors.black26),
                        ],
                      ),
                    ),
                  );
                },
              ),
      ),
    );
  }
}