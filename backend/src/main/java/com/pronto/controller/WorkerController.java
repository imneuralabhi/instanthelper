package com.pronto.controller;

import com.pronto.entity.Worker;
import com.pronto.repository.WorkerRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;
import java.util.UUID;

@RestController
@RequestMapping("/api/worker")
@RequiredArgsConstructor
public class WorkerController {

    private final WorkerRepository workerRepository;

    @GetMapping("/profile")
    public ResponseEntity<Worker> getProfile(@AuthenticationPrincipal String workerId) {
        return workerRepository.findById(UUID.fromString(workerId))
            .map(ResponseEntity::ok)
            .orElse(ResponseEntity.notFound().build());
    }

    @PutMapping("/availability")
    public ResponseEntity<Worker> updateAvailability(
        @AuthenticationPrincipal String workerId,
        @RequestBody Map<String, Boolean> request
    ) {
        return workerRepository.findById(UUID.fromString(workerId))
            .map(worker -> {
                worker.setIsAvailable(request.get("isAvailable"));
                return ResponseEntity.ok(workerRepository.save(worker));
            })
            .orElse(ResponseEntity.notFound().build());
    }

    @GetMapping("/jobs")
    public ResponseEntity<List<Map<String, Object>>> getJobs(@AuthenticationPrincipal String workerId) {
        return ResponseEntity.ok(List.of(
            Map.of("id", "job-1", "service", "Full Home Cleaning", "status", "PENDING",
                "date", "2024-01-20", "time", "10:00", "address", "Green Park, Delhi", "earnings", 750),
            Map.of("id", "job-2", "service", "AC Service", "status", "ACCEPTED",
                "date", "2024-01-21", "time", "14:00", "address", "Connaught Place, Delhi", "earnings", 450)
        ));
    }

    @GetMapping("/jobs/{id}")
    public ResponseEntity<Map<String, Object>> getJob(@PathVariable String id) {
        return ResponseEntity.ok(Map.of(
            "id", id, "service", "Full Home Cleaning", "status", "PENDING",
            "date", "2024-01-20", "time", "10:00", "address", "Green Park, Delhi",
            "customerName", "John", "earnings", 750, "phone", "+91 98765XXXXX"
        ));
    }

    @PutMapping("/jobs/{id}/accept")
    public ResponseEntity<Map<String, String>> acceptJob(@PathVariable String id) {
        return ResponseEntity.ok(Map.of("message", "Job accepted", "status", "ACCEPTED"));
    }

    @PutMapping("/jobs/{id}/reject")
    public ResponseEntity<Map<String, String>> rejectJob(@PathVariable String id) {
        return ResponseEntity.ok(Map.of("message", "Job rejected", "status", "REJECTED"));
    }

    @PutMapping("/jobs/{id}/status")
    public ResponseEntity<Map<String, String>> updateJobStatus(
        @PathVariable String id,
        @RequestBody Map<String, String> request
    ) {
        return ResponseEntity.ok(Map.of("message", "Status updated", "status", request.get("status")));
    }

    @GetMapping("/earnings")
    public ResponseEntity<Map<String, Object>> getEarnings(@AuthenticationPrincipal String workerId) {
        return ResponseEntity.ok(Map.of(
            "today", 450, "week", 2800, "month", 12500,
            "pending", 1200, "withdrawn", 8000
        ));
    }
}
