<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Publisher Dashboard - GameForge</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <script src="https://unpkg.com/lucide@latest"></script>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/index.css">

    <style>
        body {
            background: #f7f7fb;
        }

        .publisher-hero {
            border: 3px solid #000;
            border-radius: 24px;
            box-shadow: 8px 8px 0 #000;
            background: linear-gradient(135deg, #C084FC 0%, #bfdbfe 100%);
            overflow: hidden;
        }

        .publisher-card {
            border: 3px solid #000;
            border-radius: 20px;
            box-shadow: 6px 6px 0 #000;
            background: #ffffff;
            transition: 0.12s ease;
            height: 100%;
        }

        .publisher-card:hover {
            transform: translate(2px, 2px);
            box-shadow: 4px 4px 0 #000;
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

        .stat-value {
            font-size: 34px;
            font-weight: 900;
            line-height: 1;
        }

        .icon-box {
            width: 54px;
            height: 54px;
            border: 3px solid #000;
            border-radius: 16px;
            display: grid;
            place-items: center;
            background: #ffffff;
        }

        .quick-link {
            text-decoration: none;
            color: #000;
        }

        .quick-link:hover {
            color: #000;
        }

        .badge-soft {
            border: 2px solid #000;
            border-radius: 999px;
            padding: 6px 12px;
            font-weight: 800;
            background: #86efac;
            display: inline-block;
        }
    </style>
</head>

<body>
<div class="container py-5">

    <div class="publisher-hero p-4 p-md-5 mb-5">
        <div class="d-flex justify-content-between align-items-start flex-wrap gap-4">
            <div>
                <div class="badge-soft mb-3">
                    Publisher Center
                </div>

                <h1 class="fw-black fw-bold display-5 mb-3">
                    Publisher Dashboard
                </h1>

                <p class="fw-semibold mb-1">
                    Xin chào Publisher:
                    <strong>${currentUser.fullName}</strong>
                </p>

                <p class="fw-semibold mb-0">
                    Email:
                    <strong>${currentUser.email}</strong>
                </p>
            </div>

            <div class="d-flex gap-2 flex-wrap">
                <a href="${pageContext.request.contextPath}/wallet"
                   class="btn gf-btn rounded-3 px-4"
                   style="background:#86efac;">
                    <i data-lucide="wallet" width="18" height="18" class="me-1"></i>
                    Ví của tôi
                </a>

                <a href="${pageContext.request.contextPath}/"
                   class="btn btn-dark gf-btn rounded-3 px-4">
                    <i data-lucide="home" width="18" height="18" class="me-1"></i>
                    Trang chủ
                </a>
            </div>
        </div>
    </div>

    <div class="row g-4 mb-5">
        <div class="col-md-3">
            <div class="publisher-card p-4" style="background:#bfdbfe;">
                <div class="d-flex justify-content-between align-items-start mb-3">
                    <div class="fw-bold">Game</div>
                    <i data-lucide="gamepad-2" width="28" height="28"></i>
                </div>
                <div class="stat-value">--</div>
                <div class="small fw-semibold text-secondary mt-2">
                    Tổng game đã đăng
                </div>
            </div>
        </div>

        <div class="col-md-3">
            <div class="publisher-card p-4" style="background:#86efac;">
                <div class="d-flex justify-content-between align-items-start mb-3">
                    <div class="fw-bold">Doanh thu</div>
                    <i data-lucide="banknote" width="28" height="28"></i>
                </div>
                <div class="stat-value">--₫</div>
                <div class="small fw-semibold text-secondary mt-2">
                    Doanh thu tạm tính
                </div>
            </div>
        </div>

        <div class="col-md-3">
            <div class="publisher-card p-4" style="background:#fef08a;">
                <div class="d-flex justify-content-between align-items-start mb-3">
                    <div class="fw-bold">License</div>
                    <i data-lucide="key-round" width="28" height="28"></i>
                </div>
                <div class="stat-value">--</div>
                <div class="small fw-semibold text-secondary mt-2">
                    Key còn khả dụng
                </div>
            </div>
        </div>

        <div class="col-md-3">
            <div class="publisher-card p-4" style="background:#fca5a5;">
                <div class="d-flex justify-content-between align-items-start mb-3">
                    <div class="fw-bold">Payout</div>
                    <i data-lucide="send" width="28" height="28"></i>
                </div>
                <div class="stat-value">--</div>
                <div class="small fw-semibold text-secondary mt-2">
                    Yêu cầu rút tiền
                </div>
            </div>
        </div>
    </div>

    <div class="publisher-card p-4 p-md-5">
        <div class="d-flex justify-content-between align-items-center flex-wrap gap-3 mb-4">
            <div>
                <h2 class="fw-black fw-bold mb-1">Chức năng Publisher</h2>
                <p class="text-secondary fw-semibold mb-0">
                    Quản lý game, license key, media và yêu cầu payout.
                </p>
            </div>
        </div>

        <div class="row g-4">
            <div class="col-md-6 col-lg-3">
                <a href="#" class="quick-link">
                    <div class="publisher-card p-4">
                        <div class="icon-box mb-3" style="background:#bfdbfe;">
                            <i data-lucide="gamepad-2" width="28" height="28"></i>
                        </div>
                        <h5 class="fw-bold mb-2">Quản lý game</h5>
                        <p class="text-secondary fw-semibold small mb-0">
                            Thêm, sửa và theo dõi trạng thái game.
                        </p>
                    </div>
                </a>
            </div>

            <div class="col-md-6 col-lg-3">
                <a href="#" class="quick-link">
                    <div class="publisher-card p-4">
                        <div class="icon-box mb-3" style="background:#fef08a;">
                            <i data-lucide="image-plus" width="28" height="28"></i>
                        </div>
                        <h5 class="fw-bold mb-2">Upload media</h5>
                        <p class="text-secondary fw-semibold small mb-0">
                            Quản lý ảnh, trailer và nội dung hiển thị.
                        </p>
                    </div>
                </a>
            </div>

            <div class="col-md-6 col-lg-3">
                <a href="#" class="quick-link">
                    <div class="publisher-card p-4">
                        <div class="icon-box mb-3" style="background:#C084FC;">
                            <i data-lucide="key-round" width="28" height="28"></i>
                        </div>
                        <h5 class="fw-bold mb-2">License key</h5>
                        <p class="text-secondary fw-semibold small mb-0">
                            Quản lý key bán ra và key còn tồn.
                        </p>
                    </div>
                </a>
            </div>

            <div class="col-md-6 col-lg-3">
                <a href="${pageContext.request.contextPath}/publisher/payouts" class="quick-link">
                    <div class="publisher-card p-4">
                        <div class="icon-box mb-3" style="background:#86efac;">
                            <i data-lucide="banknote" width="28" height="28"></i>
                        </div>
                        <h5 class="fw-bold mb-2">Payout</h5>
                        <p class="text-secondary fw-semibold small mb-0">
                            Gửi yêu cầu rút tiền về tài khoản ngân hàng.
                        </p>
                    </div>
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