package com.pronto.controller;

import com.pronto.entity.Booking;
import com.pronto.repository.BookingRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;
import java.util.UUID;

@RestController
@RequestMapping("/api/bookings")
@RequiredArgsConstructor
public class BookingController {

    private final BookingRepository bookingRepository;

    @PostMapping
    public ResponseEntity<Booking> createBooking(@RequestBody Map<String, Object> request) {
        Booking booking = Booking.builder()
            .bookingNumber("PRN-" + System.currentTimeMillis())
            .userId(UUID.fromString(request.get("userId").toString()))
            .serviceId(UUID.fromString(request.get("serviceId").toString()))
            .addressId(UUID.fromString(request.get("addressId").toString()))
            .baseAmount(new java.math.BigDecimal(request.get("baseAmount").toString()))
            .finalAmount(new java.math.BigDecimal(request.get("finalAmount").toString()))
            .status("REQUESTED")
            .paymentStatus("PENDING")
            .build();
        return ResponseEntity.ok(bookingRepository.save(booking));
    }

    @GetMapping
    public ResponseEntity<List<Booking>> getBookings(@AuthenticationPrincipal String userId) {
        return ResponseEntity.ok(bookingRepository.findByUserIdOrderByCreatedAtDesc(UUID.fromString(userId)));
    }

    @GetMapping("/{id}")
    public ResponseEntity<Booking> getBooking(@PathVariable String id) {
        return bookingRepository.findById(UUID.fromString(id))
            .map(ResponseEntity::ok)
            .orElse(ResponseEntity.notFound().build());
    }

    @PutMapping("/{id}/cancel")
    public ResponseEntity<Booking> cancelBooking(@PathVariable String id) {
        return bookingRepository.findById(UUID.fromString(id))
            .map(booking -> {
                booking.setStatus("CANCELLED");
                return ResponseEntity.ok(bookingRepository.save(booking));
            })
            .orElse(ResponseEntity.notFound().build());
    }

    @GetMapping("/slots")
    public ResponseEntity<List<Map<String, Object>>> getSlots(
        @RequestParam String serviceId,
        @RequestParam String date
    ) {
        List<Map<String, Object>> slots = List.of(
            Map.of("id", "1", "time", "09:00", "available", true),
            Map.of("id", "2", "time", "10:00", "available", true),
            Map.of("id", "3", "time", "11:00", "available", false),
            Map.of("id", "4", "time", "14:00", "available", true),
            Map.of("id", "5", "time", "15:00", "available", true),
            Map.of("id", "6", "time", "16:00", "available", true)
        );
        return ResponseEntity.ok(slots);
    }
}
