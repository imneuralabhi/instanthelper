package com.pronto.repository;

import com.pronto.entity.ServiceCatalog;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;
import java.util.UUID;

public interface ServiceRepository extends JpaRepository<ServiceCatalog, UUID> {
    List<ServiceCatalog> findByCategory(String category);
    List<ServiceCatalog> findByNameContainingIgnoreCase(String name);
    List<ServiceCatalog> findByIsActiveTrue();
    List<ServiceCatalog> findByCategoryAndIsActiveTrue(String category);
}
