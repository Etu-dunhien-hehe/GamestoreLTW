package com.gamestore.dto;

import java.time.LocalDateTime;

public class PendingRegisterDTO {

    private String fullName;
    private String email;
    private String encodedPassword;
    private String otp;
    private LocalDateTime expiredAt;

    public PendingRegisterDTO() {}

    public PendingRegisterDTO(String fullName,
                              String email,
                              String encodedPassword,
                              String otp,
                              LocalDateTime expiredAt) {
        this.fullName = fullName;
        this.email = email;
        this.encodedPassword = encodedPassword;
        this.otp = otp;
        this.expiredAt = expiredAt;
    }

    public boolean isExpired() {
        return expiredAt == null || LocalDateTime.now().isAfter(expiredAt);
    }

    public String getFullName() {
        return fullName;
    }

    public String getEmail() {
        return email;
    }

    public String getEncodedPassword() {
        return encodedPassword;
    }

    public String getOtp() {
        return otp;
    }

    public LocalDateTime getExpiredAt() {
        return expiredAt;
    }

    public void setFullName(String fullName) {
        this.fullName = fullName;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public void setEncodedPassword(String encodedPassword) {
        this.encodedPassword = encodedPassword;
    }

    public void setOtp(String otp) {
        this.otp = otp;
    }

    public void setExpiredAt(LocalDateTime expiredAt) {
        this.expiredAt = expiredAt;
    }
}