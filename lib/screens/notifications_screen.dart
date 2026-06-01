import 'package:flutter/material.dart';
import '../data/dummy_data.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF8F3),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1C1C1C),
        title: const Text('Notifications'),
      ),
      body: ListView.separated(
        itemCount: kNotifications.length,
        padding: const EdgeInsets.symmetric(vertical: 8),
        separatorBuilder: (_, __) => Divider(
          height: 1,
          thickness: 1,
          color: Colors.black.withValues(alpha: 0.03),
        ),
        itemBuilder: (context, index) {
          final notif = kNotifications[index];
          return ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            leading: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: notif.iconColor.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(notif.icon, color: notif.iconColor, size: 22),
            ),
            title: Text(
              notif.title,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
                color: Color(0xFF1C1C1C),
              ),
            ),
            subtitle: Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(
                notif.body,
                style: TextStyle(color: Colors.grey.shade600, fontSize: 12, height: 1.3),
              ),
            ),
            trailing: Text(
              notif.time,
              style: TextStyle(color: Colors.grey.shade400, fontSize: 11),
            ),
            onTap: () {},
          );
        },
      ),
    );
  }
}