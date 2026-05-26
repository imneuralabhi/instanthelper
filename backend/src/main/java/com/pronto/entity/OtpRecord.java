package com.pronto.entity;
import jakarta.persistence.*;
import lombok.*;
import java.time.LocalDateTime;
import java.util.UUID;
@Entity @Table(name = "otp_records") @Getter @Setter @NoArgsConstructor @AllArgsConstructor @Builder
public class OtpRecord {
    @Id @GeneratedValue private UUID id;
    @Column(nullable = false, length = 15) private String phone;
    @Column(name = "otp_code", nullable = false, length = 6) private String otpCode;
    @Column(name = "expires_at", nullable = false) private LocalDateTime expiresAt;
    @Column(name = "is_used") private Boolean isUsed = false;
    @Column(name = "created_at") private LocalDateTime createdAt = LocalDateTime.now();
}
