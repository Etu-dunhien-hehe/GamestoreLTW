package com.gamestore.dto;

import java.math.BigDecimal;

import javax.validation.constraints.DecimalMin;
import javax.validation.constraints.Digits;
import javax.validation.constraints.NotNull;

public class WalletActionForm {

    @NotNull(message = "Số tiền không được để trống.")
    @DecimalMin(value = "1000.00", message = "Số tiền tối thiểu là 1.000₫.")
    @Digits(integer = 13, fraction = 2, message = "Số tiền không hợp lệ.")
    private BigDecimal amount;

    public WalletActionForm() {}

    public BigDecimal getAmount() {
        return amount;
    }

    public void setAmount(BigDecimal amount) {
        this.amount = amount;
    }
}