package com.gamestore.entity;

import java.time.LocalDateTime;

import javax.persistence.*;

@Entity
@Table(name = "license_keys")
public class LicenseKey {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "game_id", nullable = false)
    private Game game;

    @Column(name = "keyString", nullable = false, length = 255)
    private String keyString;

    @OneToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "order_item_id")
    private OrderItem orderItem;

    @ManyToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "owner_id")
    private User owner;

    @Column(nullable = false, length = 50)
    private String status;

    private LocalDateTime createdAt;
    private LocalDateTime assignedAt;

    public LicenseKey() {}

    @PrePersist
    public void prePersist() {
        if (createdAt == null) {
            createdAt = LocalDateTime.now();
        }

        if (status == null) {
            status = "AVAILABLE";
        }
    }

    public Long getId() {
        return id;
    }

    public Game getGame() {
        return game;
    }

    public String getKeyString() {
        return keyString;
    }

    public OrderItem getOrderItem() {
        return orderItem;
    }

    public User getOwner() {
        return owner;
    }

    public String getStatus() {
        return status;
    }

    public LocalDateTime getCreatedAt() {
        return createdAt;
    }

    public LocalDateTime getAssignedAt() {
        return assignedAt;
    }

    public void assignTo(User owner, OrderItem orderItem) {
        this.owner = owner;
        this.orderItem = orderItem;
        this.status = "SOLD";
        this.assignedAt = LocalDateTime.now();
    }

    public void setId(Long id) {
        this.id = id;
    }

    public void setGame(Game game) {
        this.game = game;
    }

    public void setKeyString(String keyString) {
        this.keyString = keyString;
    }

    public void setOrderItem(OrderItem orderItem) {
        this.orderItem = orderItem;
    }

    public void setOwner(User owner) {
        this.owner = owner;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public void setCreatedAt(LocalDateTime createdAt) {
        this.createdAt = createdAt;
    }

    public void setAssignedAt(LocalDateTime assignedAt) {
        this.assignedAt = assignedAt;
    }
}