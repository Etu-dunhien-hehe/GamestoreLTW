<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Duyệt KYC - Admin</title>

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
    </style>
</head>

<body>
<div class="container py-5">

    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h1 class="fw-black fw-bold mb-1">Duyệt KYC Publisher</h1>
            <p class="text-secondary fw-semibold mb-0">
                Xem hồ sơ KYC và cấp quyền Publisher cho User.
            </p>
        </div>

        <div class="d-flex gap-2">
            <a href="${pageContext.request.contextPath}/admin/users"
               class="btn gf-btn rounded-3"
               style="background:#86efac;">
                Quản lý User
            </a>

            <a href="${pageContext.request.contextPath}/admin/dashboard"
               class="btn btn-dark gf-btn rounded-3">
                Dashboard
            </a>
        </div>
    </div>

    <c:if test="${param.success == 'approved'}">
        <div class="alert alert-success border border-2 border-dark fw-semibold">
            Đã duyệt KYC và cấp quyền Publisher.
        </div>
    </c:if>

    <c:if test="${param.success == 'rejected'}">
        <div class="alert alert-warning border border-2 border-dark fw-semibold">
            Đã từ chối yêu cầu KYC.
        </div>
    </c:if>

    <c:if test="${not empty param.error}">
        <div class="alert alert-danger border border-2 border-dark fw-semibold">
            ${param.error}
        </div>
    </c:if>

    <div class="admin-card p-3 p-md-4">
        <div class="table-responsive">
            <table class="table table-hover align-middle mb-0">
                <thead class="table-dark">
                    <tr>
                        <th>ID</th>
                        <th>User</th>
                        <th>Email</th>
                        <th>Mã số thuế</th>
                        <th>Giấy tờ</th>
                        <th>Trạng thái</th>
                        <th>Ngày gửi</th>
                        <th class="text-end">Hành động</th>
                    </tr>
                </thead>

                <tbody>
                <c:choose>
                    <c:when test="${empty requests}">
                        <tr>
                            <td colspan="8" class="text-center py-4 fw-semibold text-secondary">
                                Chưa có yêu cầu KYC nào.
                            </td>
                        </tr>
                    </c:when>

                    <c:otherwise>
                        <c:forEach var="r" items="${requests}">
                            <tr>
                                <td>#${r.id}</td>
                                <td class="fw-bold">${r.user.fullName}</td>
                                <td>${r.user.email}</td>
                                <td>${r.taxId}</td>

                                <td>
                                    <a href="${pageContext.request.contextPath}${r.documentUrl}"
                                       target="_blank"
                                       class="btn btn-sm gf-btn rounded-3"
                                       style="background:#bfdbfe;">
                                        Xem
                                    </a>
                                </td>

                                <td>
                                    <c:choose>
                                        <c:when test="${r.status == 'PENDING'}">
                                            <span class="badge text-bg-warning">PENDING</span>
                                        </c:when>
                                        <c:when test="${r.status == 'APPROVED'}">
                                            <span class="badge text-bg-success">APPROVED</span>
                                        </c:when>
                                        <c:when test="${r.status == 'REJECTED'}">
                                            <span class="badge text-bg-danger">REJECTED</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="badge text-bg-secondary">${r.status}</span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>

                                <td>${r.submittedAt}</td>

                                <td class="text-end">
                                    <c:choose>
                                        <c:when test="${r.status == 'PENDING'}">
                                            <form action="${pageContext.request.contextPath}/admin/kyc/approve"
                                                  method="post"
                                                  class="d-inline"
                                                  onsubmit="return confirm('Duyệt KYC và cấp quyền Publisher?');">
                                                <input type="hidden" name="requestId" value="${r.id}">
                                                <button type="submit"
                                                        class="btn btn-sm gf-btn rounded-3"
                                                        style="background:#86efac;">
                                                    Duyệt
                                                </button>
                                            </form>

                                            <form action="${pageContext.request.contextPath}/admin/kyc/reject"
                                                  method="post"
                                                  class="d-inline"
                                                  onsubmit="return confirm('Từ chối yêu cầu KYC này?');">
                                                <input type="hidden" name="requestId" value="${r.id}">
                                                <button type="submit"
                                                        class="btn btn-sm gf-btn rounded-3"
                                                        style="background:#fca5a5;">
                                                    Từ chối
                                                </button>
                                            </form>
                                        </c:when>

                                        <c:otherwise>
                                            <span class="text-secondary fw-semibold">Đã xử lý</span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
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