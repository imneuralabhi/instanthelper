package com.pronto.controller;

import com.pronto.entity.ServiceCatalog;
import com.pronto.repository.ServiceRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/services")
@RequiredArgsConstructor
public class ServiceController {

    private final ServiceRepository serviceRepository;

    @GetMapping
    public ResponseEntity<List<ServiceCatalog>> getAllServices() {
        return ResponseEntity.ok(serviceRepository.findByIsActiveTrue());
    }

    @GetMapping("/{id}")
    public ResponseEntity<ServiceCatalog> getService(@PathVariable String id) {
        return serviceRepository.findById(java.util.UUID.fromString(id))
            .map(ResponseEntity::ok)
            .orElse(ResponseEntity.notFound().build());
    }

    @GetMapping("/category/{category}")
    public ResponseEntity<List<ServiceCatalog>> getByCategory(@PathVariable String category) {
        return ResponseEntity.ok(serviceRepository.findByCategoryAndIsActiveTrue(category));
    }

    @GetMapping("/search")
    public ResponseEntity<List<ServiceCatalog>> search(@RequestParam String q) {
        return ResponseEntity.ok(serviceRepository.findByNameContainingIgnoreCase(q));
    }

    @GetMapping("/banners")
    public ResponseEntity<List<Map<String, Object>>> getBanners() {
        List<Map<String, Object>> banners = List.of(
            Map.of("id", "1", "title", "Summer Sale", "subtitle", "40% off on cleaning", "imageUrl", "https://example.com/banner1.jpg", "ctaText", "Book Now", "ctaAction", "/services/category/Cleaning"),
            Map.of("id", "2", "title", "Refer & Earn", "subtitle", "Earn ₹50 per referral", "imageUrl", "https://example.com/banner2.jpg", "ctaText", "Share", "ctaAction", "/referral"),
            Map.of("id", "3", "title", "AC Special", "subtitle", "AC servicing from ₹599", "imageUrl", "https://example.com/banner3.jpg", "ctaText", "Book", "ctaAction", "/services/category/AC Repair")
        );
        return ResponseEntity.ok(banners);
    }
}
