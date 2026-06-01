<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Payout Publisher - GameForge</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <script src="https://unpkg.com/lucide@latest"></script>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/index.css">

    <style>
        body { background: #f7f7fb; }

        .publisher-card {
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

        .balance-text {
            font-size: 42px;
            font-weight: 900;
            color: #16a34a;
        }
    </style>
</head>

<body>
<div class="container py-5">

    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h1 class="fw-black fw-bold mb-1">Yêu cầu rút tiền Publisher</h1>
            <p class="text-secondary fw-semibold mb-0">
                Tạo yêu cầu payout để Admin phê duyệt.
            </p>
        </div>

        <div class="d-flex gap-2">
            <a href="${pageContext.request.contextPath}/publisher/dashboard"
               class="btn gf-btn rounded-3"
               style="background:#C084FC;">
                Dashboard
            </a>

            <a href="${pageContext.request.contextPath}/wallet"
               class="btn btn-dark gf-btn rounded-3">
                Ví của tôi
            </a>
        </div>
    </div>

    <c:if test="${param.success == 'requested'}">
        <div class="alert alert-success border border-2 border-dark fw-semibold">
            Đã gửi yêu cầu payout. Vui lòng chờ Admin duyệt.
        </div>
    </c:if>

    <c:if test="${not empty error}">
        <div class="alert alert-danger border border-2 border-dark fw-semibold">
            ${error}
        </div>
    </c:if>

    <div class="publisher-card p-4 p-md-5 mb-4">
        <div class="text-secondary fw-bold">Số dư có thể rút</div>
        <div class="balance-text">
            <fmt:formatNumber value="${wallet.balance}" type="number" maxFractionDigits="0" />₫
        </div>
    </div>

    <div class="publisher-card p-4 mb-5">
        <h3 class="fw-bold mb-3">Tạo yêu cầu payout</h3>

        <form action="${pageContext.request.contextPath}/publisher/payouts/request" method="post">
            <div class="mb-3">
                <label class="form-label fw-bold">Số tiền muốn rút</label>
                <input type="number"
                       name="amount"
                       min="1000"
                       step="1000"
                       required
                       class="form-control border border-2 border-dark rounded-3"
                       placeholder="Ví dụ: 50000">
            </div>

            <div class="mb-4">
                <label class="form-label fw-bold">Thông tin tài khoản ngân hàng</label>
                <textarea name="bankAccountInfo"
                          rows="4"
                          required
                          class="form-control border border-2 border-dark rounded-3"
                          placeholder="VD: MB Bank - 123456789 - HA THAI TUE"></textarea>
            </div>

            <button type="submit"
                    class="btn gf-btn rounded-3 w-100 py-3"
                    style="background:#86efac;">
                Gửi yêu cầu payout
            </button>
        </form>
    </div>

    <h2 class="fw-bold mb-3">Lịch sử payout</h2>

    <div class="publisher-card p-3">
        <div class="table-responsive">
            <table class="table table-hover align-middle mb-0">
                <thead class="table-dark">
                    <tr>
                        <th>ID</th>
                        <th>Số tiền</th>
                        <th>Ngân hàng</th>
                        <th>Trạng thái</th>
                        <th>Ngày yêu cầu</th>
                        <th>Ngày xử lý</th>
                    </tr>
                </thead>

                <tbody>
                <c:choose>
                    <c:when test="${empty requests}">
                        <tr>
                            <td colspan="6" class="text-center py-4 fw-semibold text-secondary">
                                Chưa có yêu cầu payout nào.
                            </td>
                        </tr>
                    </c:when>

                    <c:otherwise>
                        <c:forEach var="r" items="${requests}">
                            <tr>
                                <td>#${r.id}</td>

                                <td class="fw-bold">
                                    <fmt:formatNumber value="${r.amount}" type="number" maxFractionDigits="0" />₫
                                </td>

                                <td>${r.bankAccountInfo}</td>

                                <td>
                                    <c:choose>
                                        <c:when test="${r.status == 'PENDING'}">
                                            <span class="badge text-bg-warning">PENDING</span>
                                        </c:when>
                                        <c:when test="${r.status == 'PAID'}">
                                            <span class="badge text-bg-success">PAID</span>
                                        </c:when>
                                        <c:when test="${r.status == 'REJECTED'}">
                                            <span class="badge text-bg-danger">REJECTED</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="badge text-bg-secondary">${r.status}</span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>

                                <td>${r.requestedAt}</td>
                                <td>${r.processedAt}</td>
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