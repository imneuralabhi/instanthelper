package com.pronto.controller;

import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;
import java.util.UUID;

@RestController
@RequestMapping("/api/chat")
@RequiredArgsConstructor
public class ChatController {

    @GetMapping("/{bookingId}/messages")
    public ResponseEntity<List<Map<String, Object>>> getMessages(@PathVariable String bookingId) {
        return ResponseEntity.ok(List.of(
            Map.of("id", UUID.randomUUID().toString(), "senderId", "worker-001", "senderType", "WORKER", "message", "Hi! I'll be there in 15 minutes.", "createdAt", "2024-01-15T10:30:00"),
            Map.of("id", UUID.randomUUID().toString(), "senderId", "user-001", "senderType", "CUSTOMER", "message", "Great, thank you!", "createdAt", "2024-01-15T10:31:00")
        ));
    }

    @PostMapping("/{bookingId}/send")
    public ResponseEntity<Map<String, Object>> sendMessage(@PathVariable String bookingId, @RequestBody Map<String, String> request) {
        return ResponseEntity.ok(Map.of(
            "id", UUID.randomUUID().toString(),
            "bookingId", bookingId,
            "senderId", request.get("senderId"),
            "senderType", request.get("senderType"),
            "message", request.get("message"),
            "createdAt", java.time.LocalDateTime.now().toString()
        ));
    }
}
