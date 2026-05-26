package com.pronto.repository;

import com.pronto.entity.Booking;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;
import java.util.UUID;

public interface BookingRepository extends JpaRepository<Booking, UUID> {
    List<Booking> findByUserIdOrderByCreatedAtDesc(UUID userId);
    List<Booking> findByWorkerIdOrderByCreatedAtDesc(UUID workerId);
    List<Booking> findByUserIdAndStatusIn(UUID userId, List<String> statuses);
    List<Booking> findByWorkerIdAndStatusIn(UUID workerId, List<String> statuses);
    List<Booking> findByStatusIn(List<String> statuses);
    boolean existsByBookingNumber(String bookingNumber);
}
