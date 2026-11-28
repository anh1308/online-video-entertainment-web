<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!doctype html>
<html lang="vi">
  <head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>YouTube Admin - Quản lý Người dùng</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Bootstrap Icons -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    <!-- Custom Style -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
  </head>
  <body>
    <!-- Navbar Component -->
    <jsp:include page="/common/navbar.jsp" />

    <!-- Left Sidebar Component -->
    <jsp:include page="/common/sidebar.jsp" />

    <!-- Main Content Area -->
    <main class="yt-main-wrapper">
      <div class="container-fluid pt-3">
        <div class="row g-4">
          <!-- Admin Sub-Sidebar -->
          <div class="col-lg-3 col-xl-2">
            <div class="yt-admin-sidebar">
              <h5 class="fw-bold text-white border-bottom border-secondary pb-3 mb-3">
                <i class="bi bi-shield-lock-fill text-danger me-2"></i>Trang Quản trị
              </h5>
              <div class="nav flex-column">
                <a href="${pageContext.request.contextPath}/admin/categories" class="yt-admin-nav-item">
                  <i class="bi bi-tags-fill"></i> Quản lý Thể loại
                </a>
                <a href="${pageContext.request.contextPath}/admin/videos" class="yt-admin-nav-item">
                  <i class="bi bi-film"></i> Duyệt Video
                </a>
                <a href="${pageContext.request.contextPath}/admin/users" class="yt-admin-nav-item active">
                  <i class="bi bi-people-fill"></i> Quản lý Người dùng
                </a>
                <a href="${pageContext.request.contextPath}/admin/channel-requests" class="yt-admin-nav-item">
                  <i class="bi bi-person-check-fill"></i> Yêu cầu Channel
                </a>
                <a href="${pageContext.request.contextPath}/channel/video-form" class="yt-admin-nav-item" style="border-top:1px solid #333;margin-top:8px;padding-top:12px">
                  <i class="bi bi-cloud-upload-fill text-danger"></i> Đăng Video
                </a>
              </div>
            </div>
          </div>

          <!-- Main Admin Content Area -->
          <div class="col-lg-9 col-xl-10">
            <div class="yt-admin-card">
              <h4 class="fw-bold text-white mb-4"><i class="bi bi-people-fill text-danger me-2"></i>Danh sách Người dùng</h4>

              <div class="table-responsive rounded-3 border border-secondary">
                <table class="table yt-admin-table align-middle mb-0">
                  <thead>
                    <tr>
                      <th scope="col" style="width: 5%;">ID</th>
                      <th scope="col" style="width: 30%;">Email</th>
                      <th scope="col" style="width: 25%;">Họ và tên</th>
                      <th scope="col" style="width: 15%;">Vai trò</th>
                      <th scope="col" style="width: 15%;">Trạng thái</th>
                      <th scope="col" style="width: 10%;" class="text-center">Hành động</th>
                    </tr>
                  </thead>
                  <tbody>
                    <c:choose>
                      <c:when test="${not empty users}">
                        <c:forEach var="u" items="${users}">
                          <tr>
                            <th scope="row">${u.id}</th>
                            <td class="fw-semibold text-white">${u.email}</td>
                            <td>${u.name}</td>
                            <td>
                              <c:choose>
                                <c:when test="${u.role == 1}"><span class="badge bg-secondary">User</span></c:when>
                                <c:when test="${u.role == 2}"><span class="badge bg-danger">Channel</span></c:when>
                                <c:when test="${u.role == 3}"><span class="badge bg-warning text-dark fw-bold">Admin</span></c:when>
                              </c:choose>
                            </td>
                            <td>
                              <c:choose>
                                <c:when test="${u.status == 1}">
                                  <span class="badge bg-success"><i class="bi bi-unlock-fill me-1"></i>Hoạt động</span>
                                </c:when>
                                <c:otherwise>
                                  <span class="badge bg-danger"><i class="bi bi-lock-fill me-1"></i>Bị khoá</span>
                                </c:otherwise>
                              </c:choose>
                            </td>
                            <td class="text-center">
                              <c:if test="${u.role != 3}">
                                <c:choose>
                                  <c:when test="${u.status == 1}">
                                    <a href="${pageContext.request.contextPath}/admin/users?action=lock&id=${u.id}" class="btn btn-sm btn-danger fw-semibold w-100" onclick="return confirm('Bạn có chắc chắn muốn KHOÁ tài khoản này?');">
                                      <i class="bi bi-lock"></i> Khoá
                                    </a>
                                  </c:when>
                                  <c:otherwise>
                                    <a href="${pageContext.request.contextPath}/admin/users?action=unlock&id=${u.id}" class="btn btn-sm btn-success fw-semibold w-100">
                                      <i class="bi bi-unlock"></i> Mở khoá
                                    </a>
                                  </c:otherwise>
                                </c:choose>
                              </c:if>
                            </td>
                          </tr>
                        </c:forEach>
                      </c:when>
                      <c:otherwise>
                        <tr>
                          <td colspan="6" class="text-center text-secondary py-4">Không có người dùng nào.</td>
                        </tr>
                      </c:otherwise>
                    </c:choose>
                  </tbody>
                </table>
              </div>

            </div>
          </div>
        </div>
      </div>
    </main>

    <!-- Bootstrap Bundle JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

    <!-- Sidebar Toggle JS -->
    <script>
      document.addEventListener('DOMContentLoaded', function() {
        const toggleBtn = document.getElementById('sidebarToggle');
        if (toggleBtn) {
          toggleBtn.addEventListener('click', function() {
            document.body.classList.toggle('yt-sidebar-collapsed');
          });
        }
      });
    </script>
  </body>
</html>
