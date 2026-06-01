<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Thư viện của tôi - GameForge</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <script src="https://unpkg.com/lucide@latest"></script>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/index.css">

    <style>
        body {
            background: #f7f7fb;
        }

        .library-card {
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
            <h1 class="fw-black fw-bold mb-1">Thư viện của tôi</h1>
            <p class="text-secondary fw-semibold mb-0">
                Game đã mua và license key kích hoạt.
            </p>
        </div>

        <a href="${pageContext.request.contextPath}/"
           class="btn btn-dark gf-btn rounded-3">
            Về trang chủ
        </a>
    </div>

    <c:choose>
        <c:when test="${empty items}">
            <div class="library-card p-5 text-center">
                <i data-lucide="library" width="64" height="64"></i>
                <h3 class="fw-bold mt-3">Thư viện trống</h3>
                <p class="text-secondary fw-semibold">
                    Bạn chưa mua game nào.
                </p>
                <a href="${pageContext.request.contextPath}/"
                   class="btn gf-btn rounded-3"
                   style="background:#86efac;">
                    Đi mua game
                </a>
            </div>
        </c:when>

        <c:otherwise>
            <div class="row g-4">
                <c:forEach var="item" items="${items}">
                    <div class="col-md-6 col-lg-4">
                        <div class="library-card p-4 h-100">
                            <h3 class="fw-black fw-bold mb-2">
                                ${item.game.title}
                            </h3>

                            <p class="text-secondary fw-semibold mb-2">
                                Ngày mua: ${item.acquiredAt}
                            </p>

                            <div class="mb-3">
                                <span class="badge text-bg-success">${item.status}</span>
                            </div>

                            <div class="mb-3">
                                <div class="fw-bold mb-2">License Key</div>
                                <div class="key-box">
                                    ${item.licenseKey.keyString}
                                </div>
                            </div>

                            <a href="${pageContext.request.contextPath}/game/${item.game.slug}"
                               class="btn gf-btn rounded-3 w-100"
                               style="background:#bfdbfe;">
                                Xem chi tiết game
                            </a>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </c:otherwise>
    </c:choose>

</div>

<script>
    lucide.createIcons();
</script>
</body>
</html>