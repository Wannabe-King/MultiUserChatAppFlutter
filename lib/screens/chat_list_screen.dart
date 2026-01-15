import 'package:flutter/material.dart';
import '../services/chat_service.dart';
import 'chat_screen.dart';
import '../services/auth_service.dart';
import 'login_screen.dart';

class ChatListScreen extends StatefulWidget {
  final Map<String, dynamic> currentUser;
  const ChatListScreen({super.key, required this.currentUser});

  @override
  State<ChatListScreen> createState() => _ChatListScreenState();
}

class _ChatListScreenState extends State<ChatListScreen> {
  final service = ChatService();
  late Future<List<dynamic>> chatsFuture;

  @override
  void initState() {
    super.initState();
    chatsFuture = service.getMyChats();
  }

  Future<void> refresh() async {
    setState(() {
      chatsFuture = service.getMyChats();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Chats"),
            Text(
              widget.currentUser["full_name"],
              style: const TextStyle(fontSize: 12, color: Colors.black),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.redAccent),
            onPressed: () async {
              final auth = AuthService();
              await auth.logout();

              if (context.mounted) {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const LoginScreen()),
                  (_) => false,
                );
              }
            },
          ),
        ],
      ),

      body: RefreshIndicator(
        onRefresh: refresh,
        child: FutureBuilder(
          future: chatsFuture,
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return const Center(child: CircularProgressIndicator());
            }

            final chats = snapshot.data as List;

            if (chats.isEmpty) {
              return ListView(
                children: const [
                  SizedBox(height: 200),
                  Center(
                    child: Text(
                      "No chats yet",
                      style: TextStyle(fontSize: 16, color: Colors.black54),
                    ),
                  ),
                ],
              );
            }

            return ListView.separated(
              padding: const EdgeInsets.symmetric(vertical: 8),
              itemCount: chats.length,
              separatorBuilder: (_, __) => const Divider(height: 1),
              itemBuilder: (_, i) {
                final chat = chats[i];

                final title = chat["chat_name"] ?? chat["name"].substring(0, 8);

                return ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Theme.of(context).colorScheme.primary,
                    child: Text(
                      title[0].toUpperCase(),
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                  title: Text(
                    title,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  subtitle: const Text(
                    "Tap to open chat",
                    style: TextStyle(color: Colors.black54),
                  ),
                  trailing: const Icon(
                    Icons.chevron_right,
                    color: Colors.black38,
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ChatScreen(
                          chatId: chat["name"],
                          currentUser: widget.currentUser,
                        ),
                      ),
                    );
                  },
                );
              },
            );
          },
        ),
      ),

      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () async {
          final emailCtrl = TextEditingController();

          showDialog(
            context: context,
            builder: (_) => AlertDialog(
              title: const Text("Start Chat"),
              content: TextField(
                controller: emailCtrl,
                decoration: const InputDecoration(labelText: "User Email"),
              ),
              actions: [
                TextButton(
                  onPressed: () async {
                    final chatId = await service.createChat(emailCtrl.text);
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ChatScreen(
                          chatId: chatId,
                          currentUser: widget.currentUser,
                        ),
                      ),
                    );
                  },
                  child: const Text("Create"),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
