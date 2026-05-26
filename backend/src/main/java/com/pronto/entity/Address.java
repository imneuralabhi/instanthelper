package com.pronto.entity;
import jakarta.persistence.*;
import lombok.*;
import org.hibernate.annotations.CreationTimestamp;
import java.time.LocalDateTime;
import java.util.UUID;
@Entity @Table(name = "addresses") @Getter @Setter @NoArgsConstructor @AllArgsConstructor @Builder
public class Address {
    @Id @GeneratedValue private UUID id;
    @Column(name = "user_id", nullable = false) private UUID userId;
    private String label;
    @Column(name = "address_line1", nullable = false) private String addressLine1;
    @Column(name = "address_line2") private String addressLine2;
    private String city; private String state; private String pincode;
    private java.math.BigDecimal latitude; private java.math.BigDecimal longitude;
    @Column(name = "is_default") private Boolean isDefault = false;
    @CreationTimestamp @Column(name = "created_at", updatable = false) private LocalDateTime createdAt;
}
