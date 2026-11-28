<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!doctype html>
<html lang="vi">
  <head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>YouTube Admin - Duyệt Video</title>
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
                <a href="${pageContext.request.contextPath}/admin/videos" class="yt-admin-nav-item active">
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

          <!-- Main Admin Content Area -->
          <div class="col-lg-9 col-xl-10">
            <div class="yt-admin-card">
              <h4 class="fw-bold text-white mb-4"><i class="bi bi-film text-danger me-2"></i>Duyệt danh sách Video</h4>

              <div class="table-responsive rounded-3 border border-secondary">
                <table class="table yt-admin-table align-middle mb-0">
                  <thead>
                    <tr>
                      <th scope="col" style="width: 5%;">ID</th>
                      <th scope="col" style="width: 25%;">Tên Video</th>
                      <th scope="col" style="width: 15%;">Kênh tải lên</th>
                      <th scope="col" style="width: 15%;">Danh mục</th>
                      <th scope="col" style="width: 15%;">Video / Ảnh</th>
                      <th scope="col" style="width: 13%;">Trạng thái</th>
                      <th scope="col" style="width: 12%;" class="text-center">Hành động</th>
                    </tr>
                  </thead>
                  <tbody>
                    <c:choose>
                      <c:when test="${not empty videos}">
                        <c:forEach var="video" items="${videos}">
                          <tr>
                            <th scope="row">${video.id}</th>
                            <td class="fw-semibold text-white">${video.title}</td>
                            <td>
                              <span class="text-secondary"><i class="bi bi-person-circle me-1"></i>${video.userEntity != null ? video.userEntity.name : 'Unknown'}</span>
                            </td>
                            <td>
                              <span class="badge bg-secondary text-white">${video.categoryEnitity != null ? video.categoryEnitity.name : 'Chưa phân loại'}</span>
                            </td>
                            <td>
                              <a href="${pageContext.request.contextPath}/video/detail?id=${video.id}" target="_blank" title="Xem thử video">
                                <c:choose>
                                  <c:when test="${not empty video.thumbnailURL && video.thumbnailURL.startsWith('http')}">
                                    <img src="${video.thumbnailURL}" alt="thumbnail" class="rounded shadow-sm" style="width: 80px; aspect-ratio: 16/9; object-fit: cover;"
                                         onerror="this.onerror=null; this.src='https://picsum.photos/seed/${video.id}/160/90';">
                                  </c:when>
                                  <c:when test="${not empty video.thumbnailURL && video.thumbnailURL.startsWith('/')}">
                                    <img src="${pageContext.request.contextPath}${video.thumbnailURL}" alt="thumbnail" class="rounded shadow-sm" style="width: 80px; aspect-ratio: 16/9; object-fit: cover;"
                                         onerror="this.onerror=null; this.src='https://picsum.photos/seed/${video.id}/160/90';">
                                  </c:when>
                                  <c:when test="${not empty video.thumbnailURL}">
                                    <img src="${pageContext.request.contextPath}/${video.thumbnailURL}" alt="thumbnail" class="rounded shadow-sm" style="width: 80px; aspect-ratio: 16/9; object-fit: cover;"
                                         onerror="this.onerror=null; this.src='https://picsum.photos/seed/${video.id}/160/90';">
                                  </c:when>
                                  <c:otherwise>
                                    <img src="https://picsum.photos/seed/${video.id}/160/90" alt="thumbnail" class="rounded shadow-sm" style="width: 80px; aspect-ratio: 16/9; object-fit: cover;">
                                  </c:otherwise>
                                </c:choose>
                              </a>
                            </td>
                            <td>
                              <c:choose>
                                <c:when test="${video.status == 1}">
                                  <span class="badge bg-warning text-dark"><i class="bi bi-clock me-1"></i>Chờ duyệt</span>
                                </c:when>
                                <c:when test="${video.status == 2}">
                                  <span class="badge bg-secondary"><i class="bi bi-file-earmark-text me-1"></i>Nháp</span>
                                </c:when>
                                <c:when test="${video.status == 3}">
                                  <span class="badge bg-success"><i class="bi bi-check-circle me-1"></i>Đã duyệt</span>
                                </c:when>
                                <c:when test="${video.status == 4}">
                                  <span class="badge bg-danger"><i class="bi bi-x-circle me-1"></i>Từ chối</span>
                                </c:when>
                                <c:otherwise>
                                  <span class="badge bg-secondary">${video.status}</span>
                                </c:otherwise>
                              </c:choose>
                            </td>
                            <td class="text-center">
                              <div class="d-flex flex-column gap-1 align-items-center">
                                <c:choose>
                                  <c:when test="${video.status == 3}">
                                    <a href="${pageContext.request.contextPath}/admin/videos?action=unpublish&id=${video.id}"
                                       class="btn btn-sm btn-warning w-100 fw-semibold"
                                       onclick="return confirm('Bạn có muốn gỡ video này khỏi hệ thống không?');">
                                      <i class="bi bi-eye-slash me-1"></i> Gỡ
                                    </a>
                                  </c:when>
                                  <c:otherwise>
                                    <c:if test="${video.status == 1 || video.status == 4}">
                                      <a href="${pageContext.request.contextPath}/admin/videos?action=approve&id=${video.id}"
                                         class="btn btn-sm btn-success w-100 fw-semibold">
                                        <i class="bi bi-check2"></i> Duyệt
                                      </a>
                                    </c:if>
                                    <c:if test="${video.status == 1 || video.status == 2}">
                                      <a href="${pageContext.request.contextPath}/admin/videos?action=reject&id=${video.id}"
                                         class="btn btn-sm btn-danger w-100 fw-semibold">
                                        <i class="bi bi-x-lg"></i> Từ chối
                                      </a>
                                    </c:if>
                                  </c:otherwise>
                                </c:choose>
                              </div>
                            </td>
                          </tr>
                        </c:forEach>
                      </c:when>
                      <c:otherwise>
                        <tr>
                          <td colspan="7" class="text-center text-secondary py-4">Không có video nào được đăng tải.</td>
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
