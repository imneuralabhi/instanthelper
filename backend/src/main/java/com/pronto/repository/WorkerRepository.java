package com.pronto.repository;

import com.pronto.entity.Worker;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.Optional;
import java.util.UUID;

public interface WorkerRepository extends JpaRepository<Worker, UUID> {
    Optional<Worker> findByWorkerId(String workerId);
    boolean existsByWorkerId(String workerId);
    Optional<Worker> findByPhone(String phone);
}
