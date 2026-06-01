<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Quản lý tài khoản - Admin</title>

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

        .role-badge {
            display: inline-block;
            padding: 4px 8px;
            border: 2px solid #000;
            border-radius: 999px;
            font-size: 12px;
            font-weight: 800;
            background: #e9d5ff;
            margin: 2px;
        }
    </style>
</head>

<body>
<div class="container py-5">

    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h1 class="fw-black fw-bold mb-1">Quản lý tài khoản</h1>
            <p class="text-secondary fw-semibold mb-0">
                Xem, khóa và mở khóa tài khoản User / Publisher.
            </p>
        </div>

        <div class="d-flex gap-2">
            <a href="${pageContext.request.contextPath}/admin/dashboard" class="btn gf-btn rounded-3" style="background:#C084FC;">
                Dashboard
            </a>

            <a href="${pageContext.request.contextPath}/" class="btn btn-dark gf-btn rounded-3">
                Trang chủ
            </a>
        </div>
    </div>

    <c:if test="${param.success == 'locked'}">
        <div class="alert alert-warning border border-2 border-dark fw-semibold">
            Đã khóa tài khoản thành công.
        </div>
    </c:if>

    <c:if test="${param.success == 'unlocked'}">
        <div class="alert alert-success border border-2 border-dark fw-semibold">
            Đã mở khóa tài khoản thành công.
        </div>
    </c:if>

    <c:if test="${param.error == 'self-lock'}">
        <div class="alert alert-danger border border-2 border-dark fw-semibold">
            Bạn không thể tự khóa tài khoản admin đang đăng nhập.
        </div>
    </c:if>

    <div class="admin-card p-3 p-md-4">
        <div class="table-responsive">
            <table class="table table-hover align-middle mb-0">
                <thead class="table-dark">
                    <tr>
                        <th>ID</th>
                        <th>Họ tên</th>
                        <th>Email</th>
                        <th>Quyền</th>
                        <th>Trạng thái</th>
                        <th>Ngày tạo</th>
                        <th class="text-end">Hành động</th>
                    </tr>
                </thead>

                <tbody>
                <c:choose>
                    <c:when test="${empty users}">
                        <tr>
                            <td colspan="7" class="text-center py-4 fw-semibold text-secondary">
                                Chưa có tài khoản nào.
                            </td>
                        </tr>
                    </c:when>

                    <c:otherwise>
                        <c:forEach var="u" items="${users}">
                            <tr>
                                <td>#${u.id}</td>

                                <td class="fw-bold">
                                    <c:choose>
                                        <c:when test="${not empty u.fullName}">
                                            ${u.fullName}
                                        </c:when>
                                        <c:otherwise>
                                            Chưa cập nhật
                                        </c:otherwise>
                                    </c:choose>
                                </td>

                                <td>${u.email}</td>

                                <td>
                                    <c:forEach var="role" items="${u.roles}">
                                        <span class="role-badge">${role.code}</span>
                                    </c:forEach>
                                </td>

                                <td>
                                    <c:choose>
                                        <c:when test="${u.status == 'ACTIVE'}">
                                            <span class="badge text-bg-success">ACTIVE</span>
                                        </c:when>
                                        <c:when test="${u.status == 'LOCKED'}">
                                            <span class="badge text-bg-danger">LOCKED</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="badge text-bg-secondary">${u.status}</span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>

                                <td>${u.createdAt}</td>

                                <td class="text-end">
                                    <c:choose>
                                        <c:when test="${u.status == 'ACTIVE'}">
                                            <form action="${pageContext.request.contextPath}/admin/users/lock"
                                                  method="post"
                                                  class="d-inline"
                                                  onsubmit="return confirm('Bạn chắc chắn muốn khóa tài khoản này?');">
                                                <input type="hidden" name="userId" value="${u.id}">
                                                <button type="submit" class="btn btn-sm gf-btn rounded-3" style="background:#fca5a5;">
                                                    Khóa
                                                </button>
                                            </form>
                                        </c:when>

                                        <c:otherwise>
                                            <form action="${pageContext.request.contextPath}/admin/users/unlock"
                                                  method="post"
                                                  class="d-inline"
                                                  onsubmit="return confirm('Bạn chắc chắn muốn mở khóa tài khoản này?');">
                                                <input type="hidden" name="userId" value="${u.id}">
                                                <button type="submit" class="btn btn-sm gf-btn rounded-3" style="background:#86efac;">
                                                    Mở khóa
                                                </button>
                                            </form>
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