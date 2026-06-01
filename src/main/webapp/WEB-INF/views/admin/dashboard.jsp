<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard - GameForge</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <script src="https://unpkg.com/lucide@latest"></script>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/index.css">

    <style>
        body {
            background: #f7f7fb;
        }

        .admin-card {
            border: 3px solid #000;
            border-radius: 20px;
            box-shadow: 6px 6px 0 #000;
            background: #fff;
        }

        .stat-card {
            border: 3px solid #000;
            border-radius: 18px;
            box-shadow: 5px 5px 0 #000;
            background: #fff;
            min-height: 150px;
        }

        .stat-value {
            font-size: 38px;
            font-weight: 900;
            line-height: 1;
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

        .quick-link {
            display: block;
            text-decoration: none;
            color: #000;
            border: 2px solid #000;
            border-radius: 16px;
            padding: 18px;
            font-weight: 800;
            background: #fff;
            box-shadow: 4px 4px 0 #000;
            transition: 0.12s;
        }

        .quick-link:hover {
            transform: translate(2px, 2px);
            box-shadow: 2px 2px 0 #000;
            color: #000;
        }
    </style>
</head>

<body>
<div class="container py-5">

    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h1 class="fw-black fw-bold mb-1">Admin Dashboard</h1>
            <p class="text-secondary fw-semibold mb-0">
                Xin chào Admin: ${currentUser.fullName} — ${currentUser.email}
            </p>
        </div>

        <a href="${pageContext.request.contextPath}/"
           class="btn btn-dark gf-btn rounded-3">
            Về trang chủ
        </a>
    </div>

    <div class="row g-4 mb-5">
        <div class="col-md-3">
            <div class="stat-card p-4" style="background:#bfdbfe;">
                <div class="d-flex justify-content-between align-items-start mb-3">
                    <div class="fw-bold">Tổng tài khoản</div>
                    <i data-lucide="users" width="28" height="28"></i>
                </div>
                <div class="stat-value">${stats.totalUsers}</div>
                <div class="small fw-semibold text-secondary mt-2">User + Publisher + Admin</div>
            </div>
        </div>

        <div class="col-md-3">
            <div class="stat-card p-4" style="background:#86efac;">
                <div class="d-flex justify-content-between align-items-start mb-3">
                    <div class="fw-bold">Đang hoạt động</div>
                    <i data-lucide="user-check" width="28" height="28"></i>
                </div>
                <div class="stat-value">${stats.activeUsers}</div>
                <div class="small fw-semibold text-secondary mt-2">Tài khoản ACTIVE</div>
            </div>
        </div>

        <div class="col-md-3">
            <div class="stat-card p-4" style="background:#fca5a5;">
                <div class="d-flex justify-content-between align-items-start mb-3">
                    <div class="fw-bold">Bị khóa</div>
                    <i data-lucide="user-x" width="28" height="28"></i>
                </div>
                <div class="stat-value">${stats.lockedUsers}</div>
                <div class="small fw-semibold text-secondary mt-2">Tài khoản LOCKED</div>
            </div>
        </div>

        <div class="col-md-3">
            <div class="stat-card p-4" style="background:#C084FC;">
                <div class="d-flex justify-content-between align-items-start mb-3">
                    <div class="fw-bold">Publisher</div>
                    <i data-lucide="badge-check" width="28" height="28"></i>
                </div>
                <div class="stat-value">${stats.totalPublishers}</div>
                <div class="small fw-semibold text-secondary mt-2">Tài khoản có ROLE_PUBLISHER</div>
            </div>
        </div>
    </div>

    <div class="row g-4 mb-5">
        <div class="col-md-4">
            <div class="stat-card p-4" style="background:#fff7ed;">
                <div class="d-flex justify-content-between align-items-start mb-3">
                    <div class="fw-bold">Tổng số dư ví</div>
                    <i data-lucide="wallet" width="28" height="28"></i>
                </div>
                <div class="stat-value">
                    <fmt:formatNumber value="${stats.totalWalletBalance}" type="number" maxFractionDigits="0" />₫
                </div>
                <div class="small fw-semibold text-secondary mt-2">Tổng balance trong hệ thống</div>
            </div>
        </div>

        <div class="col-md-4">
            <div class="stat-card p-4" style="background:#e0f2fe;">
                <div class="d-flex justify-content-between align-items-start mb-3">
                    <div class="fw-bold">Giao dịch ví</div>
                    <i data-lucide="receipt-text" width="28" height="28"></i>
                </div>
                <div class="stat-value">${stats.totalWalletTransactions}</div>
                <div class="small fw-semibold text-secondary mt-2">DEPOSIT / WITHDRAW / PURCHASE / REFUND</div>
            </div>
        </div>

        <div class="col-md-4">
            <div class="stat-card p-4" style="background:#fde68a;">
                <div class="d-flex justify-content-between align-items-start mb-3">
                    <div class="fw-bold">Việc cần xử lý</div>
                    <i data-lucide="bell" width="28" height="28"></i>
                </div>
                <div class="stat-value">${stats.pendingKycRequests + stats.pendingPayoutRequests}</div>
                <div class="small fw-semibold text-secondary mt-2">
                    KYC: ${stats.pendingKycRequests} — Payout: ${stats.pendingPayoutRequests}
                </div>
            </div>
        </div>
    </div>

    <div class="admin-card p-4 p-md-5">
        <h2 class="fw-black fw-bold mb-4">Chức năng quản trị</h2>

        <div class="row g-4">
            <div class="col-md-3">
                <a class="quick-link" href="${pageContext.request.contextPath}/admin/users">
                    <i data-lucide="users" width="24" height="24" class="mb-2"></i>
                    <br>
                    Quản lý tài khoản
                </a>
            </div>

            <div class="col-md-3">
                <a class="quick-link" href="${pageContext.request.contextPath}/admin/kyc">
                    <i data-lucide="file-check" width="24" height="24" class="mb-2"></i>
                    <br>
                    Duyệt KYC Publisher
                </a>
            </div>

            <div class="col-md-3">
                <a class="quick-link" href="${pageContext.request.contextPath}/admin/payouts">
                    <i data-lucide="banknote" width="24" height="24" class="mb-2"></i>
                    <br>
                    Duyệt yêu cầu Payout
                </a>
            </div>

            <div class="col-md-3">
                <a class="quick-link" href="${pageContext.request.contextPath}/admin/settings">
                    <i data-lucide="settings" width="24" height="24" class="mb-2"></i>
                    <br>
                    Cài đặt hệ thống
                </a>
            </div>
        </div>
    </div>

</div>

<script>
    lucide.createIcons();
</script>
</body>
</html>