<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Cài đặt hệ thống - Admin</title>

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

        .gf-btn {
            border: 2px solid #000;
            box-shadow: 3px 3px 0 #000;
            font-weight: 800;
        }

        .gf-btn:active {
            transform: translate(2px, 2px);
            box-shadow: 1px 1px 0 #000;
        }

        .setting-value {
            font-size: 46px;
            font-weight: 900;
            color: #16a34a;
        }
    </style>
</head>

<body>
<div class="container py-5">

    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h1 class="fw-black fw-bold mb-1">Cài đặt hệ thống</h1>
            <p class="text-secondary fw-semibold mb-0">
                Quản lý tỷ lệ hoa hồng sàn nhận từ Publisher.
            </p>
        </div>

        <div class="d-flex gap-2">
            <a href="${pageContext.request.contextPath}/admin/dashboard"
               class="btn btn-dark gf-btn rounded-3">
                Dashboard
            </a>

            <a href="${pageContext.request.contextPath}/"
               class="btn gf-btn rounded-3"
               style="background:#86efac;">
                Trang chủ
            </a>
        </div>
    </div>

    <c:if test="${param.success == 'commission-updated'}">
        <div class="alert alert-success border border-2 border-dark fw-semibold">
            Đã cập nhật tỷ lệ hoa hồng thành công.
        </div>
    </c:if>

    <c:if test="${not empty error}">
        <div class="alert alert-danger border border-2 border-dark fw-semibold">
            ${error}
        </div>
    </c:if>

    <div class="admin-card p-4 p-md-5">
        <div class="row g-4 align-items-center">
            <div class="col-md-5">
                <div class="text-secondary fw-bold mb-2">Tỷ lệ hiện tại</div>
                <div class="setting-value">
                    ${commissionRate}%
                </div>
                <p class="text-secondary fw-semibold mb-0">
                    Đây là phần trăm doanh thu hệ thống giữ lại khi Publisher bán được game.
                </p>
            </div>

            <div class="col-md-7">
                <form action="${pageContext.request.contextPath}/admin/settings/commission"
                      method="post"
                      class="border border-3 border-dark rounded-4 p-4"
                      style="background:#fff7ed;">

                    <div class="mb-3">
                        <label class="form-label fw-bold">
                            Nhập tỷ lệ hoa hồng mới (%)
                        </label>

                        <input type="number"
                               name="commissionRate"
                               value="${commissionRate}"
                               min="0"
                               max="100"
                               step="0.01"
                               required
                               class="form-control border border-2 border-dark rounded-3"
                               placeholder="Ví dụ: 10">
                    </div>

                    <button type="submit"
                            class="btn gf-btn rounded-3 w-100 py-3"
                            style="background:#C084FC;">
                        Cập nhật tỷ lệ hoa hồng
                    </button>
                </form>
            </div>
        </div>
    </div>

</div>

<script>
    lucide.createIcons();
</script>
</body>
</html>