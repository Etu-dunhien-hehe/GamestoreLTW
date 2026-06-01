<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>KYC Publisher - GameForge</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <script src="https://unpkg.com/lucide@latest"></script>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/index.css">

    <style>
        body {
            background: #f7f7fb;
        }

        .kyc-card {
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
            <h1 class="fw-black fw-bold mb-1">Đăng ký Publisher</h1>
            <p class="text-secondary fw-semibold mb-0">
                Gửi thông tin KYC để được nâng cấp thành Nhà phát hành.
            </p>
        </div>

        <a href="${pageContext.request.contextPath}/" class="btn btn-dark gf-btn rounded-3">
            Trang chủ
        </a>
    </div>

    <c:if test="${param.success == 'submitted'}">
        <div class="alert alert-success border border-2 border-dark fw-semibold">
            Gửi yêu cầu KYC thành công. Vui lòng chờ Admin duyệt.
        </div>
    </c:if>

    <c:if test="${not empty error}">
        <div class="alert alert-danger border border-2 border-dark fw-semibold">
            ${error}
        </div>
    </c:if>

    <div class="kyc-card p-4 p-md-5">

        <c:choose>
            <c:when test="${sessionScope.isPublisher}">
                <div class="text-center py-4">
                    <i data-lucide="badge-check" width="64" height="64" style="color:#16a34a;"></i>
                    <h3 class="fw-bold mt-3">Bạn đã là Publisher</h3>
                    <p class="text-secondary fw-semibold">
                        Bạn đã có quyền truy cập Publisher Dashboard.
                    </p>

                    <a href="${pageContext.request.contextPath}/publisher/dashboard"
                       class="btn gf-btn rounded-3"
                       style="background:#86efac;">
                        Đi tới Publisher Dashboard
                    </a>
                </div>
            </c:when>

            <c:when test="${not empty latestRequest && latestRequest.status == 'PENDING'}">
                <div class="text-center py-4">
                    <i data-lucide="clock" width="64" height="64" style="color:#f59e0b;"></i>
                    <h3 class="fw-bold mt-3">Yêu cầu đang chờ duyệt</h3>
                    <p class="text-secondary fw-semibold mb-1">
                        Mã số thuế: ${latestRequest.taxId}
                    </p>
                    <p class="text-secondary fw-semibold">
                        Ngày gửi: ${latestRequest.submittedAt}
                    </p>

                    <a href="${pageContext.request.contextPath}${latestRequest.documentUrl}"
                       target="_blank"
                       class="btn gf-btn rounded-3"
                       style="background:#bfdbfe;">
                        Xem giấy tờ đã gửi
                    </a>
                </div>
            </c:when>

            <c:otherwise>
                <c:if test="${not empty latestRequest && latestRequest.status == 'REJECTED'}">
                    <div class="alert alert-warning border border-2 border-dark fw-semibold">
                        Yêu cầu trước đó đã bị từ chối. Bạn có thể gửi lại hồ sơ mới.
                    </div>
                </c:if>

                <form action="${pageContext.request.contextPath}/kyc/submit"
                      method="post"
                      enctype="multipart/form-data">

                    <div class="mb-3">
                        <label class="form-label fw-bold">Mã số thuế / CCCD doanh nghiệp</label>
                        <input type="text"
                               name="taxId"
                               required
                               class="form-control border border-2 border-dark rounded-3"
                               placeholder="Ví dụ: 0312345678">
                    </div>

                    <div class="mb-4">
                        <label class="form-label fw-bold">Upload giấy tờ xác minh</label>
                        <input type="file"
                               name="documentFile"
                               required
                               accept=".jpg,.jpeg,.png,.pdf"
                               class="form-control border border-2 border-dark rounded-3">
                        <div class="form-text">
                            Chấp nhận ảnh JPG/PNG hoặc PDF, tối đa khoảng 10MB.
                        </div>
                    </div>

                    <button type="submit"
                            class="btn gf-btn rounded-3 w-100 py-3"
                            style="background:#C084FC;">
                        Gửi yêu cầu KYC
                    </button>
                </form>
            </c:otherwise>
        </c:choose>

    </div>
</div>

<script>
    lucide.createIcons();
</script>
</body>
</html>