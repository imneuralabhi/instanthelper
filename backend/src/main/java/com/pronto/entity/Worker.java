package com.pronto.entity;

import jakarta.persistence.*;
import lombok.*;
import org.hibernate.annotations.CreationTimestamp;
import org.hibernate.annotations.UpdateTimestamp;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.UUID;

@Entity
@Table(name = "workers")
@Getter @Setter @NoArgsConstructor @AllArgsConstructor @Builder
public class Worker {
    @Id
    @GeneratedValue
    private UUID id;

    @Column(name = "worker_id", unique = true, nullable = false, length = 20)
    private String workerId;

    @Column(name = "password_hash", nullable = false, length = 255)
    private String passwordHash;

    @Column(nullable = false, length = 100)
    private String name;

    @Column(unique = true, nullable = false, length = 15)
    private String phone;

    @Column(length = 150)
    private String email;

    @Column(name = "profile_image_url")
    private String profileImageUrl;

    @Column(name = "is_available")
    private Boolean isAvailable = false;

    @Column(name = "is_verified")
    private Boolean isVerified = false;

    private BigDecimal rating = BigDecimal.ZERO;

    @Column(name = "total_jobs")
    private Integer totalJobs = 0;

    @Column(name = "fcm_token")
    private String fcmToken;

    @CreationTimestamp
    @Column(name = "created_at", updatable = false)
    private LocalDateTime createdAt;

    @UpdateTimestamp
    @Column(name = "updated_at")
    private LocalDateTime updatedAt;
}
