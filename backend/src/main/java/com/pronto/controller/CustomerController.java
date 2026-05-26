package com.pronto.controller;

import com.pronto.entity.User;
import com.pronto.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;

import java.util.Map;
import java.util.UUID;

@RestController
@RequestMapping("/api/customer")
@RequiredArgsConstructor
public class CustomerController {

    private final UserRepository userRepository;

    @GetMapping("/profile")
    public ResponseEntity<User> getProfile(@AuthenticationPrincipal String userId) {
        return userRepository.findById(UUID.fromString(userId))
            .map(ResponseEntity::ok)
            .orElse(ResponseEntity.notFound().build());
    }

    @PutMapping("/profile")
    public ResponseEntity<User> updateProfile(
        @AuthenticationPrincipal String userId,
        @RequestBody Map<String, String> request
    ) {
        return userRepository.findById(UUID.fromString(userId))
            .map(user -> {
                if (request.containsKey("name")) user.setName(request.get("name"));
                if (request.containsKey("email")) user.setEmail(request.get("email"));
                if (request.containsKey("fcmToken")) user.setFcmToken(request.get("fcmToken"));
                return ResponseEntity.ok(userRepository.save(user));
            })
            .orElse(ResponseEntity.notFound().build());
    }

    @GetMapping("/addresses")
    public ResponseEntity<?> getAddresses(@AuthenticationPrincipal String userId) {
        return ResponseEntity.ok(java.util.List.of());
    }

    @PostMapping("/addresses")
    public ResponseEntity<?> addAddress(@AuthenticationPrincipal String userId, @RequestBody Map<String, Object> request) {
        return ResponseEntity.ok(Map.of("message", "Address added", "id", UUID.randomUUID().toString()));
    }

    @PutMapping("/addresses/{id}")
    public ResponseEntity<?> updateAddress(@PathVariable String id, @RequestBody Map<String, Object> request) {
        return ResponseEntity.ok(Map.of("message", "Address updated"));
    }

    @DeleteMapping("/addresses/{id}")
    public ResponseEntity<?> deleteAddress(@PathVariable String id) {
        return ResponseEntity.ok(Map.of("message", "Address deleted"));
    }
}
