<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Ví của tôi - GameForge</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <script src="https://unpkg.com/lucide@latest"></script>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/index.css">

    <style>
        body {
            background: #f7f7fb;
        }

        .wallet-box {
            border: 3px solid #000;
            border-radius: 20px;
            box-shadow: 6px 6px 0 #000;
            background: #ffffff;
        }

        .wallet-balance {
            font-size: 42px;
            font-weight: 900;
            color: #16a34a;
        }

        .wallet-action-card {
            border: 2px solid #000;
            border-radius: 16px;
            box-shadow: 4px 4px 0 #000;
            background: #ffffff;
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

        .transaction-table {
            border: 2px solid #000;
            border-radius: 16px;
            overflow: hidden;
            background: #ffffff;
        }
    </style>
</head>

<body>
<div class="container py-5">

    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h1 class="fw-bold mb-1">Ví điện tử GG Wallet</h1>
            <p class="text-secondary fw-semibold mb-0">
                Quản lý số dư và lịch sử giao dịch của bạn.
            </p>
        </div>

        <a href="${pageContext.request.contextPath}/" class="btn btn-dark gf-btn rounded-3">
            Về trang chủ
        </a>
    </div>

    <c:if test="${not empty error}">
        <div class="alert alert-danger border border-2 border-dark fw-semibold">
            ${error}
        </div>
    </c:if>

    <div class="wallet-box p-4 p-md-5 mb-4">
        <div class="d-flex align-items-center gap-3 mb-3">
            <div class="d-grid place-items-center rounded-4 border border-3 border-dark"
                 style="width:64px;height:64px;background:#86efac;place-items:center;">
                <i data-lucide="wallet" width="34" height="34"></i>
            </div>

            <div>
                <div class="text-secondary fw-bold">Số dư hiện tại</div>
                <div class="wallet-balance">
                    <fmt:formatNumber value="${wallet.balance}" type="number" maxFractionDigits="0" />₫
                </div>
            </div>
        </div>

        <div class="text-secondary fw-semibold">
            Chủ ví: ${sessionScope.currentUser.fullName} — ${sessionScope.currentUser.email}
        </div>
    </div>

    <div class="row g-4 mb-5">
        <div class="col-md-6">
            <div class="wallet-action-card p-4">
                <h3 class="fw-bold mb-3">Nạp tiền demo</h3>

                <form action="${pageContext.request.contextPath}/wallet/deposit" method="post">
                    <div class="mb-3">
                        <label class="form-label fw-semibold">Số tiền</label>
                        <input type="number"
                               name="amount"
                               min="1000"
                               step="1000"
                               required
                               class="form-control border border-2 border-dark rounded-3"
                               placeholder="Ví dụ: 50000">
                    </div>

                    <button type="submit" class="btn gf-btn rounded-3 w-100" style="background:#86efac;">
                        Nạp tiền
                    </button>
                </form>
            </div>
        </div>

        <div class="col-md-6">
            <div class="wallet-action-card p-4">
                <h3 class="fw-bold mb-3">Rút tiền demo</h3>

                <form action="${pageContext.request.contextPath}/wallet/withdraw" method="post">
                    <div class="mb-3">
                        <label class="form-label fw-semibold">Số tiền</label>
                        <input type="number"
                               name="amount"
                               min="1000"
                               step="1000"
                               required
                               class="form-control border border-2 border-dark rounded-3"
                               placeholder="Ví dụ: 20000">
                    </div>

                    <button type="submit" class="btn gf-btn rounded-3 w-100" style="background:#fca5a5;">
                        Rút tiền
                    </button>
                </form>
            </div>
        </div>
    </div>

    <div class="row g-4 mb-5">
        <div class="col-md-6">
            <div class="wallet-action-card p-4">
                <h3 class="fw-bold mb-3">Mô phỏng mua game</h3>

                <form action="${pageContext.request.contextPath}/wallet/test-purchase" method="post">
                    <div class="mb-3">
                        <label class="form-label fw-semibold">Số tiền thanh toán</label>
                        <input type="number"
                               name="amount"
                               min="1000"
                               step="1000"
                               required
                               class="form-control border border-2 border-dark rounded-3"
                               placeholder="Ví dụ: 30000">
                    </div>

                    <button type="submit" class="btn gf-btn rounded-3 w-100" style="background:#111827;color:white;">
                        Test mua game
                    </button>
                </form>
            </div>
        </div>

        <div class="col-md-6">
            <div class="wallet-action-card p-4">
                <h3 class="fw-bold mb-3">Mô phỏng hoàn tiền</h3>

                <form action="${pageContext.request.contextPath}/wallet/test-refund" method="post">
                    <div class="mb-3">
                        <label class="form-label fw-semibold">Số tiền hoàn</label>
                        <input type="number"
                               name="amount"
                               min="1000"
                               step="1000"
                               required
                               class="form-control border border-2 border-dark rounded-3"
                               placeholder="Ví dụ: 30000">
                    </div>

                    <button type="submit" class="btn gf-btn rounded-3 w-100" style="background:#bfdbfe;">
                        Test hoàn tiền
                    </button>
                </form>
            </div>
        </div>
    </div>

    <h2 class="fw-bold mb-3">Lịch sử giao dịch</h2>

    <form action="${pageContext.request.contextPath}/wallet" method="get" class="wallet-action-card p-3 mb-4">
        <div class="row g-3 align-items-end">
            <div class="col-md-4">
                <label class="form-label fw-bold">Loại giao dịch</label>
                <select name="type" class="form-select border border-2 border-dark rounded-3">
                    <option value="">Tất cả</option>
                    <option value="DEPOSIT" ${selectedType == 'DEPOSIT' ? 'selected' : ''}>Nạp tiền</option>
                    <option value="WITHDRAW" ${selectedType == 'WITHDRAW' ? 'selected' : ''}>Rút tiền</option>
                    <option value="PURCHASE" ${selectedType == 'PURCHASE' ? 'selected' : ''}>Mua game</option>
                    <option value="REFUND" ${selectedType == 'REFUND' ? 'selected' : ''}>Hoàn tiền</option>
                    <option value="PAYOUT" ${selectedType == 'PAYOUT' ? 'selected' : ''}>Payout</option>
                    <option value="ADJUSTMENT" ${selectedType == 'ADJUSTMENT' ? 'selected' : ''}>Điều chỉnh</option>
                </select>
            </div>

            <div class="col-md-4">
                <label class="form-label fw-bold">Trạng thái</label>
                <select name="status" class="form-select border border-2 border-dark rounded-3">
                    <option value="">Tất cả</option>
                    <option value="SUCCESS" ${selectedStatus == 'SUCCESS' ? 'selected' : ''}>SUCCESS</option>
                    <option value="FAILED" ${selectedStatus == 'FAILED' ? 'selected' : ''}>FAILED</option>
                    <option value="PENDING" ${selectedStatus == 'PENDING' ? 'selected' : ''}>PENDING</option>
                </select>
            </div>

            <div class="col-md-4 d-flex gap-2">
                <button type="submit" class="btn gf-btn rounded-3 w-100" style="background:#bfdbfe;">
                    Lọc
                </button>

                <a href="${pageContext.request.contextPath}/wallet"
                   class="btn btn-dark gf-btn rounded-3 w-100">
                    Reset
                </a>
            </div>
        </div>
    </form>

    <div class="transaction-table">
        <table class="table table-hover mb-0 align-middle">
            <thead class="table-dark">
            <tr>
                <th>ID</th>
                <th>Loại</th>
                <th>Số tiền</th>
                <th>Trạng thái</th>
                <th>Tham chiếu</th>
                <th>Thời gian</th>
            </tr>
            </thead>

            <tbody>
            <c:choose>
                <c:when test="${empty transactions}">
                    <tr>
                        <td colspan="6" class="text-center py-4 fw-semibold text-secondary">
                            Chưa có giao dịch nào.
                        </td>
                    </tr>
                </c:when>

                <c:otherwise>
                    <c:forEach var="tx" items="${transactions}">
                        <tr>
                            <td>#${tx.id}</td>

                            <td>
                                <c:choose>
                                    <c:when test="${tx.type == 'DEPOSIT'}">
                                        <span class="badge text-bg-success">NẠP TIỀN</span>
                                    </c:when>

                                    <c:when test="${tx.type == 'WITHDRAW'}">
                                        <span class="badge text-bg-danger">RÚT TIỀN</span>
                                    </c:when>

                                    <c:when test="${tx.type == 'PURCHASE'}">
                                        <span class="badge text-bg-dark">MUA GAME</span>
                                    </c:when>

                                    <c:when test="${tx.type == 'REFUND'}">
                                        <span class="badge text-bg-info">HOÀN TIỀN</span>
                                    </c:when>

                                    <c:when test="${tx.type == 'PAYOUT'}">
                                        <span class="badge text-bg-warning">PAYOUT</span>
                                    </c:when>

                                    <c:when test="${tx.type == 'ADJUSTMENT'}">
                                        <span class="badge text-bg-primary">ĐIỀU CHỈNH</span>
                                    </c:when>

                                    <c:otherwise>
                                        <span class="badge text-bg-secondary">${tx.type}</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>

                            <td class="fw-bold">
                                <fmt:formatNumber value="${tx.amount}" type="number" maxFractionDigits="0" />₫
                            </td>

                            <td>
                                <c:choose>
                                    <c:when test="${tx.status == 'SUCCESS'}">
                                        <span class="badge text-bg-success">SUCCESS</span>
                                    </c:when>

                                    <c:when test="${tx.status == 'FAILED'}">
                                        <span class="badge text-bg-danger">FAILED</span>
                                    </c:when>

                                    <c:when test="${tx.status == 'PENDING'}">
                                        <span class="badge text-bg-warning">PENDING</span>
                                    </c:when>

                                    <c:otherwise>
                                        <span class="badge text-bg-secondary">${tx.status}</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>

                            <td>${tx.referenceId}</td>
                            <td>${tx.createdAt}</td>
                        </tr>
                    </c:forEach>
                </c:otherwise>
            </c:choose>
            </tbody>
        </table>
    </div>

    <c:if test="${not empty transactionPage}">
        <div class="d-flex justify-content-between align-items-center mt-4">
            <div class="fw-semibold text-secondary">
                Tổng ${transactionPage.totalItems} giao dịch —
                Trang ${transactionPage.page}/${transactionPage.totalPages}
            </div>

            <div class="d-flex gap-2">
                <c:if test="${transactionPage.hasPrevious}">
                    <a class="btn gf-btn rounded-3"
                       style="background:#bfdbfe;"
                       href="${pageContext.request.contextPath}/wallet?page=${transactionPage.page - 1}&type=${selectedType}&status=${selectedStatus}">
                        Trước
                    </a>
                </c:if>

                <c:if test="${transactionPage.hasNext}">
                    <a class="btn gf-btn rounded-3"
                       style="background:#86efac;"
                       href="${pageContext.request.contextPath}/wallet?page=${transactionPage.page + 1}&type=${selectedType}&status=${selectedStatus}">
                        Sau
                    </a>
                </c:if>
            </div>
        </div>
    </c:if>

</div>

<script>
    lucide.createIcons();
</script>
</body>
</html>