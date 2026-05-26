package com.pronto.entity;
import jakarta.persistence.*;
import lombok.*;
import org.hibernate.annotations.CreationTimestamp;
import java.time.LocalDateTime;
import java.util.UUID;
@Entity @Table(name = "reviews") @Getter @Setter @NoArgsConstructor @AllArgsConstructor @Builder
public class Review {
    @Id @GeneratedValue private UUID id;
    @Column(name = "booking_id", unique = true, nullable = false) private UUID bookingId;
    @Column(name = "user_id", nullable = false) private UUID userId;
    @Column(name = "worker_id", nullable = false) private UUID workerId;
    private Integer rating;
    private String comment;
    @CreationTimestamp @Column(name = "created_at", updatable = false) private LocalDateTime createdAt;
}
