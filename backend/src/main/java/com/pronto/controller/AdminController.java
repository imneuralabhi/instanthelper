package com.pronto.controller;

import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/admin")
@RequiredArgsConstructor
public class AdminController {

    @GetMapping("/dashboard")
    public ResponseEntity<Map<String, Object>> getDashboard() {
        return ResponseEntity.ok(Map.of(
            "totalUsers", 1250,
            "totalWorkers", 85,
            "totalBookings", 5420,
            "revenue", 2500000
        ));
    }

    @GetMapping("/users")
    public ResponseEntity<List<Map<String, Object>>> getUsers() {
        return ResponseEntity.ok(List.of());
    }

    @GetMapping("/workers")
    public ResponseEntity<List<Map<String, Object>>> getWorkers() {
        return ResponseEntity.ok(List.of());
    }
}
