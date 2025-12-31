import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:project_riverpod/providers/ai_provider.dart';

class AiScreen extends ConsumerWidget {
  const AiScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final chatState = ref.watch(AiProvider);
    final chatNotifier = ref.read(AiProvider.notifier);
    final controller = TextEditingController();

    return Scaffold(
      backgroundColor: const Color(0xFFF5EFEA),
      appBar: AppBar(
        backgroundColor: const Color(0xFF6F4E37),
        centerTitle: true,
        title: const Text(
          "Anna AI",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.group, color: Colors.white),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.settings, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),

      body: Column(
        children: [
          /// QUICK ACTION CARDS CENTER
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _quickActionCard(context, "📘 Ringkas Materi", () {
                  chatNotifier.sendMessage("Tolong ringkas materi kuliah saya");
                }),
                _quickActionCard(context, "💡 Cari Ide", () {
                  chatNotifier.sendMessage("Bantu saya cari ide kreatif");
                }),
                _quickActionCard(context, "❓ Tanya Bebas", () {
                  chatNotifier.sendMessage("Saya mau bertanya bebas");
                }),
              ],
            ),
          ),

          /// CHAT LIST
          Expanded(
            child: chatState.messages.isEmpty
                ? Center(
                    child: Text(
                      "👋 Hai! Aku Anna AI, asisten belajar kamu.\nPilih fitur di atas atau ketik pertanyaanmu ✨",
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.brown[800], fontSize: 16),
                    ),
                  )
                : ListView.builder(
                    reverse: true,
                    padding: const EdgeInsets.all(12),
                    itemCount: chatState.messages.length,
                    itemBuilder: (context, index) {
                      final msg = chatState
                          .messages[chatState.messages.length - 1 - index];
                      return Align(
                        alignment: msg.isUser
                            ? Alignment.centerRight
                            : Alignment.centerLeft,
                        child: Container(
                          constraints: BoxConstraints(
                            maxWidth:
                                MediaQuery.of(context).size.width * 0.75,
                          ),
                          margin: const EdgeInsets.symmetric(vertical: 6),
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: msg.isUser
                                ? const Color(0xFF6F4E37)
                                : const Color(0xFFD7CCC8),
                            borderRadius: BorderRadius.only(
                              topLeft: const Radius.circular(18),
                              topRight: const Radius.circular(18),
                              bottomLeft: msg.isUser
                                  ? const Radius.circular(18)
                                  : Radius.zero,
                              bottomRight: msg.isUser
                                  ? Radius.zero
                                  : const Radius.circular(18),
                            ),
                          ),
                          child: Text(
                            msg.text,
                            style: TextStyle(
                                color:
                                    msg.isUser ? Colors.white : Colors.black87,
                                fontSize: 15),
                          ),
                        ),
                      );
                    },
                  ),
          ),

          if (chatState.isLoading) const LinearProgressIndicator(),

          /// INPUT FIELD
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            color: Colors.white,
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: controller,
                    decoration: InputDecoration(
                      hintText: "Tanya Anna AI...",
                      filled: true,
                      fillColor: const Color(0xFFF1ECE8),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                CircleAvatar(
                  backgroundColor: const Color(0xFF6F4E37),
                  child: IconButton(
                    icon: const Icon(Icons.send, color: Colors.white),
                    onPressed: () {
                      if (controller.text.trim().isEmpty) return;
                      chatNotifier.sendMessage(controller.text);
                      controller.clear();
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _quickActionCard(BuildContext context, String title, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 130,
        margin: const EdgeInsets.symmetric(horizontal: 6),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: const Color(0xFFD7CCC8),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.brown.shade200.withOpacity(0.5),
              blurRadius: 6,
              offset: const Offset(2, 2),
            )
          ],
        ),
        child: Center(
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
                color: Colors.brown[800],
                fontWeight: FontWeight.bold,
                fontSize: 14),
          ),
        ),
      ),
    );
  }
}
