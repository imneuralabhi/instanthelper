package com.pronto.entity;
import jakarta.persistence.*;
import lombok.*;
import org.hibernate.annotations.CreationTimestamp;
import java.time.LocalDateTime;
import java.util.UUID;
@Entity @Table(name = "chat_messages") @Getter @Setter @NoArgsConstructor @AllArgsConstructor @Builder
public class ChatMessage {
    @Id @GeneratedValue private UUID id;
    @Column(name = "booking_id", nullable = false) private UUID bookingId;
    @Column(name = "sender_id", nullable = false) private UUID senderId;
    @Column(name = "sender_type", nullable = false, length = 20) private String senderType;
    @Column(columnDefinition = "TEXT") private String message;
    @Column(name = "image_url") private String imageUrl;
    @Column(name = "is_read") private Boolean isRead = false;
    @CreationTimestamp @Column(name = "created_at", updatable = false) private LocalDateTime createdAt;
}
