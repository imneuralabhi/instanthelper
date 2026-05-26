package com.pronto.service;

import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.security.SecureRandom;
import java.time.LocalDateTime;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;

@Service
@RequiredArgsConstructor
public class OtpService {

    private final Map<String, OtpData> otpStore = new ConcurrentHashMap<>();
    private final SecureRandom random = new SecureRandom();

    public void generateAndSend(String phone) {
        String otp = String.format("%06d", random.nextInt(999999));
        otpStore.put(phone, new OtpData(otp, LocalDateTime.now().plusMinutes(5)));
        System.out.println("OTP for " + phone + ": " + otp);
    }

    public boolean verify(String phone, String otp) {
        OtpData data = otpStore.get(phone);
        if (data == null) return false;
        if (LocalDateTime.now().isAfter(data.expiresAt)) {
            otpStore.remove(phone);
            return false;
        }
        if (data.code.equals(otp)) {
            otpStore.remove(phone);
            return true;
        }
        return false;
    }

    private record OtpData(String code, LocalDateTime expiresAt) {}
}
