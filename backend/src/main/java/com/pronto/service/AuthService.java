package com.pronto.service;

import com.pronto.entity.User;
import com.pronto.entity.Worker;
import com.pronto.entity.Wallet;
import com.pronto.repository.UserRepository;
import com.pronto.repository.WorkerRepository;
import com.pronto.repository.WalletRepository;
import com.pronto.security.JwtTokenProvider;
import com.pronto.utils.OtpGenerator;
import com.pronto.utils.ReferralCodeGenerator;
import lombok.RequiredArgsConstructor;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.Map;

@Service
@RequiredArgsConstructor
public class AuthService {

    private final UserRepository userRepository;
    private final WorkerRepository workerRepository;
    private final WalletRepository walletRepository;
    private final OtpService otpService;
    private final JwtTokenProvider jwtTokenProvider;
    private final PasswordEncoder passwordEncoder;

    @Transactional
    public Map<String, Object> sendOtp(String phone) {
        otpService.generateAndSend(phone);
        return Map.of("message", "OTP sent successfully", "phone", phone);
    }

    @Transactional
    public Map<String, Object> verifyOtp(String phone, String otp) {
        boolean isValid = otpService.verify(phone, otp);
        if (!isValid) {
            throw new RuntimeException("Invalid or expired OTP");
        }

        User user = userRepository.findByPhone(phone).orElseGet(() -> {
            User newUser = User.builder()
                .phone(phone)
                .referralCode(ReferralCodeGenerator.generate())
                .build();
            return userRepository.save(newUser);
        });

        Wallet wallet = walletRepository.findByOwnerIdAndOwnerType(user.getId(), "CUSTOMER")
            .orElseGet(() -> {
                Wallet newWallet = Wallet.builder()
                    .ownerId(user.getId())
                    .ownerType("CUSTOMER")
                    .build();
                return walletRepository.save(newWallet);
            });

        String accessToken = jwtTokenProvider.generateAccessToken(user.getId().toString(), "CUSTOMER");
        String refreshToken = jwtTokenProvider.generateRefreshToken(user.getId().toString());

        return Map.of(
            "accessToken", accessToken,
            "refreshToken", refreshToken,
            "user", Map.of(
                "id", user.getId().toString(),
                "phone", user.getPhone(),
                "name", user.getName() != null ? user.getName() : "",
                "role", "CUSTOMER"
            )
        );
    }

    @Transactional
    public Map<String, Object> workerLogin(String workerId, String password) {
        Worker worker = workerRepository.findByWorkerId(workerId)
            .orElseThrow(() -> new RuntimeException("Invalid worker credentials"));

        if (!passwordEncoder.matches(password, worker.getPasswordHash())) {
            throw new RuntimeException("Invalid worker credentials");
        }

        Wallet wallet = walletRepository.findByOwnerIdAndOwnerType(worker.getId(), "WORKER")
            .orElseGet(() -> {
                Wallet newWallet = Wallet.builder()
                    .ownerId(worker.getId())
                    .ownerType("WORKER")
                    .build();
                return walletRepository.save(newWallet);
            });

        String accessToken = jwtTokenProvider.generateAccessToken(worker.getId().toString(), "WORKER");
        String refreshToken = jwtTokenProvider.generateRefreshToken(worker.getId().toString());

        return Map.of(
            "accessToken", accessToken,
            "refreshToken", refreshToken,
            "worker", Map.of(
                "id", worker.getId().toString(),
                "workerId", worker.getWorkerId(),
                "name", worker.getName(),
                "role", "WORKER"
            )
        );
    }
}
