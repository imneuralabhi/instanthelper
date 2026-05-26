package com.pronto.controller;

import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;
import java.util.UUID;

@RestController
@RequestMapping("/api/reviews")
@RequiredArgsConstructor
public class ReviewController {

    @PostMapping
    public ResponseEntity<Map<String, Object>> submitReview(@RequestBody Map<String, Object> request) {
        return ResponseEntity.ok(Map.of(
            "id", UUID.randomUUID().toString(),
            "bookingId", request.get("bookingId"),
            "rating", request.get("rating"),
            "message", "Review submitted successfully"
        ));
    }

    @GetMapping("/worker/{workerId}")
    public ResponseEntity<List<Map<String, Object>>> getWorkerReviews(@PathVariable String workerId) {
        return ResponseEntity.ok(List.of(
            Map.of("id", UUID.randomUUID().toString(), "rating", 5, "comment", "Excellent service!", "createdAt", "2024-01-10"),
            Map.of("id", UUID.randomUUID().toString(), "rating", 4, "comment", "Good work, slightly late", "createdAt", "2024-01-05")
        ));
    }
}
