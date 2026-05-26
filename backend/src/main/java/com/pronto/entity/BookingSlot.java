package com.pronto.entity;
import jakarta.persistence.*;
import lombok.*;
import java.time.LocalDate;
import java.time.LocalTime;
import java.util.UUID;
@Entity @Table(name = "booking_slots") @Getter @Setter @NoArgsConstructor @AllArgsConstructor @Builder
public class BookingSlot {
    @Id @GeneratedValue private UUID id;
    @Column(name = "service_id", nullable = false) private UUID serviceId;
    @Column(name = "slot_date", nullable = false) private LocalDate slotDate;
    @Column(name = "slot_time", nullable = false) private LocalTime slotTime;
    @Column(name = "is_available") private Boolean isAvailable = true;
    @Column(name = "max_bookings") private Integer maxBookings = 3;
    @Column(name = "current_bookings") private Integer currentBookings = 0;
}
