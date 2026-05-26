package com.pronto.entity;
import jakarta.persistence.*;
import lombok.*;
import org.hibernate.annotations.CreationTimestamp;
import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.UUID;
@Entity @Table(name = "transactions") @Getter @Setter @NoArgsConstructor @AllArgsConstructor @Builder
public class Transaction {
    @Id @GeneratedValue private UUID id;
    @Column(name = "wallet_id", nullable = false) private UUID walletId;
    @Column(name = "booking_id") private UUID bookingId;
    @Column(nullable = false, length = 30) private String type;
    @Column(nullable = false, precision = 10, scale = 2) private BigDecimal amount;
    private String description;
    @Column(name = "reference_id") private String referenceId;
    @CreationTimestamp @Column(name = "created_at", updatable = false) private LocalDateTime createdAt;
}
