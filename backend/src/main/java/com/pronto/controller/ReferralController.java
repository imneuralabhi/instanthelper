package com.pronto.controller;

import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/referral")
@RequiredArgsConstructor
public class ReferralController {

    @GetMapping("/my-code")
    public ResponseEntity<Map<String, String>> getReferralCode(@AuthenticationPrincipal String userId) {
        return ResponseEntity.ok(Map.of("code", "PRONTO2024", "reward", "50"));
    }

    @GetMapping("/history")
    public ResponseEntity<List<Map<String, Object>>> getReferralHistory(@AuthenticationPrincipal String userId) {
        return ResponseEntity.ok(List.of(
            Map.of("name", "Amit S.", "status", "Booked", "rewarded", true),
            Map.of("name", "Priya M.", "status", "Signed up", "rewarded", false)
        ));
    }
}
