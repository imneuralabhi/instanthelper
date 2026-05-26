package com.pronto.entity;
import jakarta.persistence.*;
import lombok.*;
import org.hibernate.annotations.CreationTimestamp;
import java.time.LocalDateTime;
import java.util.UUID;
@Entity @Table(name = "notifications") @Getter @Setter @NoArgsConstructor @AllArgsConstructor @Builder
public class Notification {
    @Id @GeneratedValue private UUID id;
    @Column(name = "user_id") private UUID userId;
    @Column(name = "worker_id") private UUID workerId;
    @Column(nullable = false, length = 200) private String title;
    @Column(nullable = false) private String body;
    private String type;
    @Column(name = "is_read") private Boolean isRead = false;
    @Column(columnDefinition = "jsonb") private String payload;
    @CreationTimestamp @Column(name = "created_at", updatable = false) private LocalDateTime createdAt;
}
