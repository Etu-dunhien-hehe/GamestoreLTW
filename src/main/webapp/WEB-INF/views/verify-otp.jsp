<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Xác thực OTP - GameForge</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <script src="https://unpkg.com/lucide@latest"></script>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/index.css">

    <style>
        body {
            min-height: 100vh;
            background: #f7f7fb;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .otp-card {
            width: 100%;
            max-width: 460px;
            border: 3px solid #000;
            border-radius: 22px;
            box-shadow: 7px 7px 0 #000;
            background: #fff;
            padding: 32px;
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

        .otp-input {
            font-size: 28px;
            font-weight: 900;
            text-align: center;
            letter-spacing: 8px;
        }
    </style>
</head>

<body>

<div class="otp-card">
    <div class="text-center mb-4">
        <div class="mx-auto mb-3 d-grid border border-3 border-dark rounded-4"
             style="width:70px;height:70px;place-items:center;background:#C084FC;">
            <i data-lucide="mail-check" width="36" height="36"></i>
        </div>

        <h1 class="fw-black fw-bold mb-2">Xác thực OTP</h1>

        <p class="text-secondary fw-semibold mb-0">
            Nhập mã OTP đã gửi đến:
        </p>

        <div class="fw-bold">${email}</div>
    </div>

    <c:if test="${not empty success}">
        <div class="alert alert-success border border-2 border-dark fw-semibold">
            ${success}
        </div>
    </c:if>

    <c:if test="${not empty error}">
        <div class="alert alert-danger border border-2 border-dark fw-semibold">
            ${error}
        </div>
    </c:if>

    <form action="${pageContext.request.contextPath}/verify-otp" method="post">
        <div class="mb-4">
            <label class="form-label fw-bold">Mã OTP</label>
            <input type="text"
                   name="otp"
                   maxlength="6"
                   required
                   class="form-control border border-2 border-dark rounded-3 otp-input"
                   placeholder="000000">
        </div>

        <button type="submit"
                class="btn gf-btn rounded-3 w-100 py-3"
                style="background:#86efac;">
            Xác thực tài khoản
        </button>
    </form>

    <div class="text-center mt-4">
        <a href="${pageContext.request.contextPath}/login"
           class="fw-bold text-dark">
            Quay lại đăng nhập
        </a>
    </div>
</div>

<script>
    lucide.createIcons();
</script>
</body>
</html>