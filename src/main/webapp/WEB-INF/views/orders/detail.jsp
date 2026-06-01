<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Chi tiết đơn hàng - GameForge</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <script src="https://unpkg.com/lucide@latest"></script>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/index.css">

    <style>
        body {
            background: #f7f7fb;
        }

        .order-card {
            border: 3px solid #000;
            border-radius: 20px;
            box-shadow: 6px 6px 0 #000;
            background: #fff;
        }

        .key-box {
            font-family: monospace;
            background: #111827;
            color: #86efac;
            border-radius: 10px;
            padding: 10px 12px;
            font-weight: 800;
            word-break: break-all;
        }

        .gf-btn {
            border: 2px solid #000;
            box-shadow: 3px 3px 0 #000;
            font-weight: 800;
        }

        .gf-btn:active {
            transform: translate(2px, 2px);
            box-shadow: 1px 1px 0 #000;
        }
    </style>
</head>

<body>
<div class="container py-5">

    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h1 class="fw-black fw-bold mb-1">Đơn hàng #${order.id}</h1>
            <p class="text-secondary fw-semibold mb-0">
                Ngày tạo: ${order.createdAt}
            </p>
        </div>

        <div class="d-flex gap-2">
            <a href="${pageContext.request.contextPath}/orders"
               class="btn gf-btn rounded-3"
               style="background:#bfdbfe;">
                Lịch sử đơn hàng
            </a>

            <a href="${pageContext.request.contextPath}/library"
               class="btn btn-dark gf-btn rounded-3">
                Thư viện
            </a>
        </div>
    </div>

    <div class="order-card p-4 p-md-5 mb-4">
        <div class="row g-4">
            <div class="col-md-3">
                <div class="text-secondary fw-bold">Tạm tính</div>
                <div class="fs-4 fw-black fw-bold">
                    <fmt:formatNumber value="${order.subtotalAmount}" type="number" maxFractionDigits="0" />₫
                </div>
            </div>

            <div class="col-md-3">
                <div class="text-secondary fw-bold">Giảm giá</div>
                <div class="fs-4 fw-black fw-bold">
                    <fmt:formatNumber value="${order.discountAmount}" type="number" maxFractionDigits="0" />₫
                </div>
            </div>

            <div class="col-md-3">
                <div class="text-secondary fw-bold">Tổng tiền</div>
                <div class="fs-4 fw-black fw-bold" style="color:#16a34a;">
                    <fmt:formatNumber value="${order.totalAmount}" type="number" maxFractionDigits="0" />₫
                </div>
            </div>

            <div class="col-md-3">
                <div class="text-secondary fw-bold">Trạng thái</div>
                <div>
                    <span class="badge text-bg-success fs-6">${order.status}</span>
                </div>
            </div>
        </div>
    </div>

    <h2 class="fw-bold mb-3">Sản phẩm trong đơn</h2>

    <div class="row g-4">
        <c:forEach var="item" items="${items}">
            <div class="col-md-6">
                <div class="order-card p-4 h-100">
                    <h3 class="fw-black fw-bold mb-2">
                        ${item.game.title}
                    </h3>

                    <p class="text-secondary fw-semibold mb-2">
                        Số lượng: ${item.quantity}
                    </p>

                    <p class="fw-bold mb-2">
                        Giá đã thanh toán:
                        <fmt:formatNumber value="${item.paidAmount}" type="number" maxFractionDigits="0" />₫
                    </p>

                    <div class="mb-3">
                        <span class="badge text-bg-success">${item.status}</span>
                    </div>

                    <a href="${pageContext.request.contextPath}/game/${item.game.slug}"
                       class="btn gf-btn rounded-3"
                       style="background:#86efac;">
                        Xem game
                    </a>
                </div>
            </div>
        </c:forEach>
    </div>

</div>

<script>
    lucide.createIcons();
</script>
</body>
</html>