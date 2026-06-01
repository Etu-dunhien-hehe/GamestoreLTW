<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Lịch sử đơn hàng - GameForge</title>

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
            <h1 class="fw-black fw-bold mb-1">Lịch sử đơn hàng</h1>
            <p class="text-secondary fw-semibold mb-0">
                Xem lại các đơn hàng đã thanh toán.
            </p>
        </div>

        <div class="d-flex gap-2">
            <a href="${pageContext.request.contextPath}/library"
               class="btn gf-btn rounded-3"
               style="background:#86efac;">
                Thư viện
            </a>

            <a href="${pageContext.request.contextPath}/"
               class="btn btn-dark gf-btn rounded-3">
                Trang chủ
            </a>
        </div>
    </div>

    <div class="order-card p-3 p-md-4">
        <div class="table-responsive">
            <table class="table table-hover align-middle mb-0">
                <thead class="table-dark">
                    <tr>
                        <th>Mã đơn</th>
                        <th>Tạm tính</th>
                        <th>Giảm giá</th>
                        <th>Tổng tiền</th>
                        <th>Trạng thái</th>
                        <th>Ngày tạo</th>
                        <th>Ngày thanh toán</th>
                        <th class="text-end">Chi tiết</th>
                    </tr>
                </thead>

                <tbody>
                <c:choose>
                    <c:when test="${empty orders}">
                        <tr>
                            <td colspan="8" class="text-center py-4 fw-semibold text-secondary">
                                Bạn chưa có đơn hàng nào.
                            </td>
                        </tr>
                    </c:when>

                    <c:otherwise>
                        <c:forEach var="o" items="${orders}">
                            <tr>
                                <td class="fw-bold">#${o.id}</td>

                                <td>
                                    <fmt:formatNumber value="${o.subtotalAmount}" type="number" maxFractionDigits="0" />₫
                                </td>

                                <td>
                                    <fmt:formatNumber value="${o.discountAmount}" type="number" maxFractionDigits="0" />₫
                                </td>

                                <td class="fw-bold">
                                    <fmt:formatNumber value="${o.totalAmount}" type="number" maxFractionDigits="0" />₫
                                </td>

                                <td>
                                    <c:choose>
                                        <c:when test="${o.status == 'PAID'}">
                                            <span class="badge text-bg-success">PAID</span>
                                        </c:when>
                                        <c:when test="${o.status == 'PENDING'}">
                                            <span class="badge text-bg-warning">PENDING</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="badge text-bg-secondary">${o.status}</span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>

                                <td>${o.createdAt}</td>
                                <td>${o.paidAt}</td>

                                <td class="text-end">
                                    <a href="${pageContext.request.contextPath}/orders/${o.id}"
                                       class="btn btn-sm gf-btn rounded-3"
                                       style="background:#bfdbfe;">
                                        Xem
                                    </a>
                                </td>
                            </tr>
                        </c:forEach>
                    </c:otherwise>
                </c:choose>
                </tbody>
            </table>
        </div>
    </div>

</div>

<script>
    lucide.createIcons();
</script>
</body>
</html>