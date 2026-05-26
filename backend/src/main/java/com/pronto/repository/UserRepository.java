package com.pronto.repository;

import com.pronto.entity.User;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.Optional;
import java.util.UUID;

public interface UserRepository extends JpaRepository<User, UUID> {
    Optional<User> findByPhone(String phone);
    boolean existsByPhone(String phone);
    boolean existsByReferralCode(String referralCode);
    Optional<User> findByReferralCode(String referralCode);
}
