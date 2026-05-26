package com.pronto.entity;
import jakarta.persistence.*;
import lombok.*;
import org.hibernate.annotations.CreationTimestamp;
import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.UUID;
@Entity @Table(name = "referrals") @Getter @Setter @NoArgsConstructor @AllArgsConstructor @Builder
public class Referral {
    @Id @GeneratedValue private UUID id;
    @Column(name = "referrer_id", nullable = false) private UUID referrerId;
    @Column(name = "referred_user_id", nullable = false) private UUID referredUserId;
    @Column(name = "reward_amount") private BigDecimal rewardAmount = new BigDecimal("50.00");
    @Column(name = "is_rewarded") private Boolean isRewarded = false;
    @CreationTimestamp @Column(name = "created_at", updatable = false) private LocalDateTime createdAt;
}
