package com.pronto.controller;

import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;
import java.util.UUID;

@RestController
@RequestMapping("/api/wallet")
@RequiredArgsConstructor
public class WalletController {

    @GetMapping
    public ResponseEntity<Map<String, Object>> getWallet(@AuthenticationPrincipal String userId) {
        return ResponseEntity.ok(Map.of("balance", 1250.0, "cashback", 150.0, "ownerId", userId));
    }

    @PostMapping("/add-money")
    public ResponseEntity<Map<String, String>> addMoney(@AuthenticationPrincipal String userId, @RequestBody Map<String, Double> request) {
        return ResponseEntity.ok(Map.of("message", "Money added successfully"));
    }

    @GetMapping("/transactions")
    public ResponseEntity<List<Map<String, Object>>> getTransactions(@AuthenticationPrincipal String userId) {
        return ResponseEntity.ok(List.of(
            Map.of("id", UUID.randomUUID().toString(), "type", "CREDIT", "amount", 500, "description", "Added money", "date", "2024-01-15"),
            Map.of("id", UUID.randomUUID().toString(), "type", "DEBIT", "amount", 999, "description", "Home Cleaning", "date", "2024-01-14"),
            Map.of("id", UUID.randomUUID().toString(), "type", "CASHBACK", "amount", 50, "description", "Referral reward", "date", "2024-01-10")
        ));
    }

    @PostMapping("/withdraw")
    public ResponseEntity<Map<String, String>> withdraw(@AuthenticationPrincipal String userId, @RequestBody Map<String, Double> request) {
        return ResponseEntity.ok(Map.of("message", "Withdrawal requested"));
    }
}
