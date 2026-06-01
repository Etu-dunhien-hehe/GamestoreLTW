<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>${statusCode} - ${errorTitle}</title>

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

        .error-card {
            max-width: 640px;
            width: 100%;
            background: #fff;
            border: 3px solid #000;
            border-radius: 24px;
            box-shadow: 8px 8px 0 #000;
            padding: 44px;
            text-align: center;
        }

        .error-code {
            font-size: 86px;
            line-height: 1;
            font-weight: 900;
            color: #C084FC;
            text-shadow: 3px 3px 0 #000;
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

<div class="error-card">
    <div class="mb-3">
        <i data-lucide="triangle-alert" width="64" height="64"></i>
    </div>

    <div class="error-code">${statusCode}</div>

    <h1 class="fw-black fw-bold mt-3 mb-3">
        ${errorTitle}
    </h1>

    <p class="text-secondary fw-semibold mb-4">
        ${errorMessage}
    </p>

    <div class="small text-secondary mb-4">
        ${requestUri}
    </div>

    <div class="d-flex justify-content-center gap-3 flex-wrap">
        <a href="${pageContext.request.contextPath}/"
           class="btn gf-btn rounded-3 px-4 py-2"
           style="background:#86efac;">
            Về trang chủ
        </a>

        <a href="javascript:history.back()"
           class="btn btn-dark gf-btn rounded-3 px-4 py-2">
            Quay lại
        </a>
    </div>
</div>

<script>
    lucide.createIcons();
</script>

</body>
</html>