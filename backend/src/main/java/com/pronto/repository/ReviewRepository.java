package com.pronto.repository;
import com.pronto.entity.Review;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;
import java.util.UUID;
public interface ReviewRepository extends JpaRepository<Review, UUID> {
    List<Review> findByWorkerIdOrderByCreatedAtDesc(UUID workerId);
    Review findByBookingId(UUID bookingId);
}
