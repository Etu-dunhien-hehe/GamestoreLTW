<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Mua hàng thành công - GameForge</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <script src="https://unpkg.com/lucide@latest"></script>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/index.css">

    <style>
        body {
            background: #f7f7fb;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .success-card {
            max-width: 620px;
            width: 100%;
            border: 3px solid #000;
            border-radius: 24px;
            box-shadow: 8px 8px 0 #000;
            background: #fff;
            padding: 44px;
            text-align: center;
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

<div class="success-card">
    <div class="mb-3">
        <i data-lucide="badge-check" width="72" height="72" style="color:#16a34a;"></i>
    </div>

    <h1 class="fw-black fw-bold mb-3">Mua hàng thành công!</h1>

    <p class="text-secondary fw-semibold mb-1">
        Đơn hàng của bạn đã được thanh toán.
    </p>

    <p class="fw-bold mb-4">
        Mã đơn hàng: #${orderId}
    </p>

    <div class="d-flex justify-content-center gap-3 flex-wrap">
        <a href="${pageContext.request.contextPath}/library"
           class="btn gf-btn rounded-3 px-4 py-2"
           style="background:#86efac;">
            Xem thư viện
        </a>

        <a href="${pageContext.request.contextPath}/wallet"
           class="btn gf-btn rounded-3 px-4 py-2"
           style="background:#bfdbfe;">
            Xem ví
        </a>

        <a href="${pageContext.request.contextPath}/"
           class="btn btn-dark gf-btn rounded-3 px-4 py-2">
            Trang chủ
        </a>
    </div>
</div>

<script>
    lucide.createIcons();
</script>
</body>
</html>