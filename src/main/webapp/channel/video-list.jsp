<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!doctype html>
<html lang="vi">
  <head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>YouTube Studio - Danh sách Video của Kênh</title>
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
          <!-- Channel Sub-Sidebar -->
          <div class="col-lg-3 col-xl-2">
            <div class="yt-admin-sidebar">
              <h5 class="fw-bold text-white border-bottom border-secondary pb-3 mb-3">
                <i class="bi bi-camera-video-fill text-danger me-2"></i>YouTube Studio
              </h5>
              <div class="nav flex-column">
                <a href="${pageContext.request.contextPath}/channel/videos" class="yt-admin-nav-item active">
                  <i class="bi bi-play-btn-fill"></i> Danh sách Video
                </a>
                <a href="${pageContext.request.contextPath}/channel/video-form" class="yt-admin-nav-item">
                  <i class="bi bi-plus-circle-fill"></i> Tải lên Video Mới
                </a>
                <a href="${pageContext.request.contextPath}/user/profile" class="yt-admin-nav-item">
                  <i class="bi bi-person-circle"></i> Kênh của tôi
                </a>
              </div>
            </div>
          </div>

          <!-- Main Content Area -->
          <div class="col-lg-9 col-xl-10">
            <div class="yt-admin-card">
              <div class="d-flex justify-content-between align-items-center mb-4 flex-wrap gap-2">
                <h4 class="m-0 fw-bold text-white"><i class="bi bi-play-btn-fill text-danger me-2"></i>Quản lý Video Kênh</h4>
                <a href="${pageContext.request.contextPath}/channel/video-form" class="btn btn-danger px-4 py-2 fw-semibold rounded-pill">
                  <i class="bi bi-plus-circle me-1"></i> Tải lên video mới
                </a>
              </div>
              
              <c:if test="${not empty message}">
                <div class="alert alert-success alert-dismissible fade show mb-3" role="alert">
                  <i class="bi bi-check-circle-fill me-2"></i>${message}
                  <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                </div>
              </c:if>
              <c:if test="${not empty error}">
                <div class="alert alert-danger alert-dismissible fade show mb-3" role="alert">
                  <i class="bi bi-exclamation-triangle-fill me-2"></i>${error}
                  <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                </div>
              </c:if>

              <div class="table-responsive rounded-3 border border-secondary">
                <table class="table yt-admin-table align-middle mb-0">
                  <thead>
                    <tr>
                      <th scope="col" style="width: 5%;">ID</th>
                      <th scope="col" style="width: 25%;">Tên video</th>
                      <th scope="col" style="width: 15%;">Thể loại</th>
                      <th scope="col" style="width: 20%;">Video</th>
                      <th scope="col" style="width: 15%;">Ảnh Thumbnail</th>
                      <th scope="col" style="width: 10%;">Trạng thái</th>
                      <th scope="col" style="width: 10%;" class="text-center">Hành động</th>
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
                              <span class="badge bg-secondary text-white">
                                ${video.categoryEnitity != null ? video.categoryEnitity.name : 'Chưa phân loại'}
                              </span>
                            </td>
                            <td>
                              <c:choose>
                                <c:when test="${not empty video.videoURL}">
                                  <c:choose>
                                    <c:when test="${video.videoURL.startsWith('http')}">
                                      <video src="${video.videoURL}" controls style="width:160px; aspect-ratio:16/9; object-fit:cover; border-radius:6px; background:#000;"></video>
                                    </c:when>
                                    <c:otherwise>
                                      <video src="${pageContext.request.contextPath}${video.videoURL}" controls style="width:160px; aspect-ratio:16/9; object-fit:cover; border-radius:6px; background:#000;"></video>
                                    </c:otherwise>
                                  </c:choose>
                                </c:when>
                                <c:otherwise>
                                  <span class="text-secondary fst-italic">Không có video</span>
                                </c:otherwise>
                              </c:choose>
                            </td>
                            <td>
                              <c:choose>
                                <c:when test="${not empty video.thumbnailURL && video.thumbnailURL.startsWith('http')}">
                                  <img src="${video.thumbnailURL}" alt="Thumbnail" class="rounded shadow-sm" style="width:100px; aspect-ratio:16/9; object-fit:cover;"
                                       onerror="this.onerror=null; this.src='https://picsum.photos/seed/${video.id}/160/90';">
                                </c:when>
                                <c:when test="${not empty video.thumbnailURL && video.thumbnailURL.startsWith('/')}">
                                  <img src="${pageContext.request.contextPath}${video.thumbnailURL}" alt="Thumbnail" class="rounded shadow-sm" style="width:100px; aspect-ratio:16/9; object-fit:cover;"
                                       onerror="this.onerror=null; this.src='https://picsum.photos/seed/${video.id}/160/90';">
                                </c:when>
                                <c:when test="${not empty video.thumbnailURL}">
                                  <img src="${pageContext.request.contextPath}/${video.thumbnailURL}" alt="Thumbnail" class="rounded shadow-sm" style="width:100px; aspect-ratio:16/9; object-fit:cover;"
                                       onerror="this.onerror=null; this.src='https://picsum.photos/seed/${video.id}/160/90';">
                                </c:when>
                                <c:otherwise>
                                  <img src="https://picsum.photos/seed/${video.id}/160/90" alt="Thumbnail" class="rounded shadow-sm" style="width:100px; aspect-ratio:16/9; object-fit:cover;">
                                </c:otherwise>
                              </c:choose>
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
                                  <span class="badge bg-danger"><i class="bi bi-x-circle me-1"></i>Bị từ chối</span>
                                </c:when>
                                <c:otherwise>
                                  <span class="badge bg-secondary">${video.status}</span>
                                </c:otherwise>
                              </c:choose>
                            </td>
                            <td class="text-center">
                              <div class="d-flex justify-content-center gap-1">
                                <a href="${pageContext.request.contextPath}/channel/video-form/edit?id=${video.id}" class="btn btn-sm btn-outline-warning" title="Sửa">
                                  <i class="bi bi-pencil"></i>
                                </a>
                                <a href="${pageContext.request.contextPath}/channel/video-form/delete?id=${video.id}" class="btn btn-sm btn-outline-danger" title="Xoá" onclick="return confirm('Bạn có chắc chắn muốn xoá video này?');">
                                  <i class="bi bi-trash"></i>
                                </a>
                              </div>
                            </td>
                          </tr>
                        </c:forEach>
                      </c:when>
                      <c:otherwise>
                        <tr>
                          <td colspan="7" class="text-center text-secondary py-5">
                            <i class="bi bi-folder-x display-4 d-block mb-2 text-secondary"></i>
                            Bạn chưa tải lên video nào.
                          </td>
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
