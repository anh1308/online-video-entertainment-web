<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!doctype html>
<html lang="vi">
  <head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>YouTube Admin - Quản lý Thể loại</title>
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
                <a href="${pageContext.request.contextPath}/admin/categories" class="yt-admin-nav-item active">
                  <i class="bi bi-tags-fill"></i> Quản lý Thể loại
                </a>
                <a href="${pageContext.request.contextPath}/admin/videos" class="yt-admin-nav-item">
                  <i class="bi bi-film"></i> Duyệt Video
                </a>
                <a href="${pageContext.request.contextPath}/admin/users" class="yt-admin-nav-item">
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

          <!-- Main Admin Content -->
          <div class="col-lg-9 col-xl-10">
            <div class="row g-4">
              <!-- Form thêm/sửa -->
              <div class="col-lg-5">
                <div class="yt-admin-card">
                  <h5 class="fw-bold text-white mb-4">
                    <i class="bi ${isEdit ? 'bi-pencil-square text-warning' : 'bi-plus-circle-fill text-danger'} me-2"></i>
                    ${isEdit ? 'Cập nhật Thể loại' : 'Thêm Thể loại Mới'}
                  </h5>
                  
                  <c:if test="${not empty error}">
                    <div class="alert alert-danger mb-3 py-2 px-3 small">${error}</div>
                  </c:if>

                  <form method="post" action="${pageContext.request.contextPath}/admin/categories">
                    <input type="hidden" name="id" value="${bean.id}">
                    
                    <div class="mb-3">
                      <label class="yt-form-label">Tên thể loại</label>
                      <input type="text" class="form-control yt-form-input" name="name" value="${bean.name}" placeholder="Nhập tên thể loại..." required>
                      <small class="text-danger d-block mt-1">${bean.errors.errName}</small>
                    </div>

                    <div class="mb-4">
                      <label class="yt-form-label d-block">Trạng thái</label>
                      <div class="form-check form-check-inline text-white">
                        <input class="form-check-input" type="radio" name="status" value="1" id="catStatus1" ${(bean == null || bean.status == 1) ? 'checked' : ''}>
                        <label class="form-check-label" for="catStatus1">Hoạt động</label>
                      </div>
                      <div class="form-check form-check-inline text-white">
                        <input class="form-check-input" type="radio" name="status" value="0" id="catStatus0" ${bean.status == 0 ? 'checked' : ''}>
                        <label class="form-check-label" for="catStatus0">Tạm khoá</label>
                      </div>
                    </div>

                    <div class="d-flex gap-2">
                      <button type="submit" class="btn btn-danger flex-fill fw-semibold py-2">
                        <i class="bi bi-save me-1"></i>${isEdit ? 'Cập nhật' : 'Lưu thể loại'}
                      </button>
                      <c:if test="${isEdit}">
                        <a href="${pageContext.request.contextPath}/admin/categories" class="btn btn-outline-secondary py-2">Hủy</a>
                      </c:if>
                    </div>
                  </form>
                </div>
              </div>

              <!-- Danh sách thể loại -->
              <div class="col-lg-7">
                <div class="yt-admin-card">
                  <h5 class="fw-bold text-white mb-4"><i class="bi bi-list-task text-danger me-2"></i>Danh sách Thể loại</h5>
                  
                  <div class="table-responsive rounded-3 border border-secondary">
                    <table class="table yt-admin-table align-middle mb-0">
                      <thead>
                        <tr>
                          <th style="width: 15%;">ID</th>
                          <th style="width: 45%;">Tên Thể loại</th>
                          <th style="width: 25%;">Trạng thái</th>
                          <th style="width: 15%;" class="text-center">Hành động</th>
                        </tr>
                      </thead>
                      <tbody>
                        <c:choose>
                          <c:when test="${not empty categories}">
                            <c:forEach var="cat" items="${categories}">
                              <tr>
                                <td>${cat.id}</td>
                                <td class="fw-semibold text-white">${cat.name}</td>
                                <td>
                                  <c:choose>
                                    <c:when test="${cat.status == 1}">
                                      <span class="badge bg-success">Hoạt động</span>
                                    </c:when>
                                    <c:otherwise>
                                      <span class="badge bg-secondary">Tạm khoá</span>
                                    </c:otherwise>
                                  </c:choose>
                                </td>
                                <td class="text-center">
                                  <div class="d-flex gap-1 justify-content-center">
                                    <a href="${pageContext.request.contextPath}/admin/categories?action=edit&id=${cat.id}" class="btn btn-sm btn-outline-warning" title="Sửa">
                                      <i class="bi bi-pencil"></i>
                                    </a>
                                    <a href="${pageContext.request.contextPath}/admin/categories?action=delete&id=${cat.id}" class="btn btn-sm btn-outline-danger" title="Xoá" onclick="return confirm('Bạn có chắc chắn muốn xoá danh mục này?');">
                                      <i class="bi bi-trash"></i>
                                    </a>
                                  </div>
                                </td>
                              </tr>
                            </c:forEach>
                          </c:when>
                          <c:otherwise>
                            <tr>
                              <td colspan="4" class="text-center text-secondary py-4">Chưa có thể loại nào.</td>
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
