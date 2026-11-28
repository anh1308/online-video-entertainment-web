<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!doctype html>
<html lang="vi">
  <head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>YouTube - Danh sách đã thích</title>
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
        <h4 class="mb-4 fw-bold text-white"><i class="bi bi-heart-fill text-danger me-2"></i>Video đã thích</h4>
        
        <div class="row row-cols-1 row-cols-sm-2 row-cols-md-3 row-cols-xl-4 g-3 g-md-4">
          <c:choose>
            <c:when test="${not empty favorites}">
              <c:forEach var="fav" items="${favorites}">
                <c:set var="video" value="${fav.video}" />
                <div class="col">
                  <div class="yt-video-card">
                    <!-- Thumbnail Wrapper -->
                    <a href="${pageContext.request.contextPath}/video/detail?id=${video.id}" class="yt-thumb-container text-decoration-none">
                      <c:choose>
                        <c:when test="${not empty video.thumbnailURL && video.thumbnailURL.startsWith('http')}">
                          <img src="${video.thumbnailURL}" class="yt-thumb-img" alt="${video.title}" loading="lazy"
                               onerror="this.onerror=null; this.src='https://picsum.photos/seed/${video.id}/400/225';">
                        </c:when>
                        <c:when test="${not empty video.thumbnailURL && video.thumbnailURL.startsWith('/')}">
                          <img src="${pageContext.request.contextPath}${video.thumbnailURL}" class="yt-thumb-img" alt="${video.title}" loading="lazy"
                               onerror="this.onerror=null; this.src='https://picsum.photos/seed/${video.id}/400/225';">
                        </c:when>
                        <c:when test="${not empty video.thumbnailURL}">
                          <img src="${pageContext.request.contextPath}/${video.thumbnailURL}" class="yt-thumb-img" alt="${video.title}" loading="lazy"
                               onerror="this.onerror=null; this.src='https://picsum.photos/seed/${video.id}/400/225';">
                        </c:when>
                        <c:otherwise>
                          <img src="https://picsum.photos/seed/${video.id}/400/225" class="yt-thumb-img" alt="${video.title}">
                        </c:otherwise>
                      </c:choose>
                      <div class="yt-duration-badge">
                        <i class="bi bi-eye-fill me-1"></i>${video.views != null ? video.views : 0}
                      </div>
                    </a>

                    <!-- Video Details Info -->
                    <div class="yt-video-info">
                      <div class="yt-channel-avatar">
                        <c:choose>
                          <c:when test="${not empty video.userEntity && not empty video.userEntity.name}">
                            ${video.userEntity.name.substring(0,1).toUpperCase()}
                          </c:when>
                          <c:otherwise>Y</c:otherwise>
                        </c:choose>
                      </div>

                      <div class="yt-details-meta">
                        <a href="${pageContext.request.contextPath}/video/detail?id=${video.id}" class="text-decoration-none">
                          <h3 class="yt-video-title" title="${video.title}">${video.title}</h3>
                        </a>
                        <a href="#" class="yt-channel-name" onclick="return false;">
                          <span>${video.userEntity != null ? video.userEntity.name : 'YouTube Creator'}</span>
                          <i class="bi bi-check-circle-fill text-secondary" style="font-size: 0.75rem;"></i>
                        </a>
                        <div class="yt-video-stats">
                          <span>${video.views != null ? video.views : 0} lượt xem</span>
                          <span class="mx-1">•</span>
                          <span>${video.categoryEnitity != null ? video.categoryEnitity.name : 'Khác'}</span>
                        </div>

                        <!-- Remove from favorites -->
                        <div class="yt-card-action-bar">
                          <a href="${pageContext.request.contextPath}/video/detail?id=${video.id}&action=favorite" class="yt-card-action-btn text-danger">
                            <i class="bi bi-heartbreak-fill me-1"></i> Bỏ thích
                          </a>
                        </div>
                      </div>
                    </div>
                  </div>
                </div>
              </c:forEach>
            </c:when>
            <c:otherwise>
              <div class="col-12 text-center py-5">
                <i class="bi bi-heart-break display-3 text-secondary"></i>
                <h4 class="mt-3 text-white">Danh sách video đã thích trống</h4>
                <p class="text-secondary">Hãy truy cập trang chủ và lưu lại những video bạn yêu thích.</p>
                <a href="${pageContext.request.contextPath}/home" class="btn btn-danger rounded-pill px-4 py-2 mt-2">
                  <i class="bi bi-house-door me-1"></i>Về Trang Chủ
                </a>
              </div>
            </c:otherwise>
          </c:choose>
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
