import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../chat/chat_screen.dart';

class InboxScreen extends StatelessWidget {
  const InboxScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final currentUserId = FirebaseAuth.instance.currentUser!.uid;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        title: const Text(
          'Inbox',
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('chat_rooms')
            .where('users', arrayContains: currentUserId)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(color: Color(0xFFE53935)),
            );
          }
          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(child: Text('No messages yet'));
          }

          final docs = snapshot.data!.docs;
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: docs.length,
            itemBuilder: (context, index) {
              final roomData = docs[index].data() as Map<String, dynamic>;
              final List<dynamic> users = roomData['users'] ?? [];
              final otherUserId = users.firstWhere(
                (id) => id != currentUserId,
                orElse: () => '',
              );

              if (otherUserId.isEmpty) return const SizedBox();

              Timestamp? lastMsgTime = roomData['timestamp'];
              Timestamp? myLastReadTime = roomData['lastRead_$currentUserId'];
              String? lastSenderId =
                  roomData['lastMessageSenderId']; // بنجيب مين اللي بعت

              // الرسالة تعتبر جديدة لو:
              // 1. وقتها أحدث من وقت قراءتي
              // 2. ومش أنا اللي بعتها (عشان لما أنا أبعت ميبقاش فيه علامة)
              bool isUnread =
                  lastMsgTime != null &&
                  (myLastReadTime == null ||
                      lastMsgTime.compareTo(myLastReadTime) > 0) &&
                  lastSenderId != currentUserId;

              return FutureBuilder<DocumentSnapshot>(
                future: FirebaseFirestore.instance
                    .collection('donors')
                    .doc(otherUserId)
                    .get(),
                builder: (context, userSnapshot) {
                  String otherName = 'Unknown User';
                  if (userSnapshot.hasData && userSnapshot.data!.exists) {
                    final userData =
                        userSnapshot.data!.data() as Map<String, dynamic>;
                    otherName = userData['name'] ?? 'Unknown User';
                  }

                  return ListTile(
                    // هنا بنغير لون الأيقونة لو في رسالة جديدة
                    leading: CircleAvatar(
                      backgroundColor: isUnread
                          ? const Color(0xFFE53935)
                          : const Color(0xFFFFEBEE),
                      child: Icon(
                        Icons.person,
                        color: isUnread
                            ? Colors.white
                            : const Color(0xFFE53935),
                      ),
                    ),
                    title: Text(
                      otherName,
                      style: TextStyle(
                        fontWeight: isUnread
                            ? FontWeight.bold
                            : FontWeight.normal,
                        color: isUnread ? Colors.black : Colors.black54,
                      ),
                    ),
                    subtitle: Text(
                      roomData['lastMessage'] ?? 'Tap to open chat',
                      style: TextStyle(
                        fontWeight: isUnread
                            ? FontWeight.bold
                            : FontWeight.normal,
                        color: isUnread ? Colors.black87 : Colors.grey,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    // هنا بنحط نقطة حمرا لو في رسايل جديدة
                    trailing: isUnread
                        ? Container(
                            width: 12,
                            height: 12,
                            decoration: const BoxDecoration(
                              color: Color(0xFFE53935),
                              shape: BoxShape.circle,
                            ),
                          )
                        : null,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ChatScreen(
                            receiverId: otherUserId,
                            receiverName: otherName,
                          ),
                        ),
                      );
                    },
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
