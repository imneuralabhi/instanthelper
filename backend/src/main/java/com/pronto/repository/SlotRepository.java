package com.pronto.repository;
import com.pronto.entity.BookingSlot;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;
import java.util.UUID;
public interface SlotRepository extends JpaRepository<BookingSlot, UUID> {
    List<BookingSlot> findByServiceIdAndSlotDate(UUID serviceId, java.time.LocalDate date);
}
