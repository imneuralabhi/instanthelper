package com.pronto.controller;

import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;
import java.util.UUID;

@RestController
@RequestMapping("/api/notifications")
@RequiredArgsConstructor
public class NotificationController {

    @GetMapping
    public ResponseEntity<List<Map<String, Object>>> getNotifications() {
        return ResponseEntity.ok(List.of(
            Map.of("id", UUID.randomUUID().toString(), "title", "Booking Confirmed", "body", "Your booking PRN-20240115 has been confirmed", "type", "BOOKING", "isRead", false, "createdAt", "2024-01-15T10:00:00"),
            Map.of("id", UUID.randomUUID().toString(), "title", "Payment Successful", "body", "₹999 debited from your wallet", "type", "PAYMENT", "isRead", true, "createdAt", "2024-01-14T15:30:00"),
            Map.of("id", UUID.randomUUID().toString(), "title", "Refer a Friend", "body", "Earn ₹50 for every friend who books", "type", "PROMOTION", "isRead", false, "createdAt", "2024-01-10T09:00:00")
        ));
    }

    @PutMapping("/{id}/read")
    public ResponseEntity<Map<String, String>> markAsRead(@PathVariable String id) {
        return ResponseEntity.ok(Map.of("message", "Notification marked as read"));
    }

    @PutMapping("/read-all")
    public ResponseEntity<Map<String, String>> markAllAsRead() {
        return ResponseEntity.ok(Map.of("message", "All notifications marked as read"));
    }
}
