package com.gamestore.entity;

import java.time.LocalDateTime;

import javax.persistence.*;

@Entity
@Table(name = "library_items")
public class LibraryItem {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "user_id", nullable = false)
    private User user;

    @ManyToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "game_id", nullable = false)
    private Game game;

    @OneToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "license_key_id", nullable = false)
    private LicenseKey licenseKey;

    @Column(nullable = false, length = 50)
    private String status;

    private LocalDateTime acquiredAt;

    public LibraryItem() {}

    @PrePersist
    public void prePersist() {
        if (status == null) {
            status = "ACTIVE";
        }

        if (acquiredAt == null) {
            acquiredAt = LocalDateTime.now();
        }
    }

    public Long getId() {
        return id;
    }

    public User getUser() {
        return user;
    }

    public Game getGame() {
        return game;
    }

    public LicenseKey getLicenseKey() {
        return licenseKey;
    }

    public String getStatus() {
        return status;
    }

    public LocalDateTime getAcquiredAt() {
        return acquiredAt;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public void setUser(User user) {
        this.user = user;
    }

    public void setGame(Game game) {
        this.game = game;
    }

    public void setLicenseKey(LicenseKey licenseKey) {
        this.licenseKey = licenseKey;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public void setAcquiredAt(LocalDateTime acquiredAt) {
        this.acquiredAt = acquiredAt;
    }
}