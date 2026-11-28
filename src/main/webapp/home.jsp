<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!doctype html>
<html lang="vi">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>AnhTuyp - Trang chủ</title>
  <meta name="description" content="Xem video, chia sẻ và yêu thích các video mới nhất trên YouTube VideoHub.">
  <!-- Bootstrap CSS -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <!-- Bootstrap Icons -->
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
  <!-- Google Fonts (Inter & Roboto) -->
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
  <!-- Custom YouTube Style -->
  <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body>

  <!-- Top Navbar Component -->
  <jsp:include page="/common/navbar.jsp" />

  <!-- Left Sidebar Component -->
  <jsp:include page="/common/sidebar.jsp" />

  <!-- Main Content Wrapper -->
  <main class="yt-main-wrapper">

    <!-- Category Tag Pills Bar (Lấy động từ CSDL) -->
    <div class="yt-tag-bar-wrapper">
      <div class="yt-tag-bar">
        <!-- Nút Tất cả -->
        <a href="${pageContext.request.contextPath}/home" 
           class="yt-tag-pill ${empty selectedCatId ? 'active' : ''}">
          Tất cả
        </a>

        <!-- Danh sách Thể loại động từ database -->
        <c:forEach var="cat" items="${categories}">
          <a href="${pageContext.request.contextPath}/home?cat=${cat.id}" 
             class="yt-tag-pill ${selectedCatId == cat.id ? 'active' : ''}">
            ${cat.name}
          </a>
        </c:forEach>
      </div>
    </div>

    <!-- Thông tin tìm kiếm / bộ lọc nếu có -->
    <c:if test="${not empty searchQuery}">
      <div class="d-flex align-items-center justify-content-between mb-3 px-1">
        <h5 class="m-0 text-white font-weight-normal">
          Kết quả tìm kiếm cho: <span class="fw-bold text-danger">"${searchQuery}"</span>
        </h5>
        <a href="${pageContext.request.contextPath}/home" class="btn btn-sm btn-outline-secondary">Xoá bộ lọc</a>
      </div>
    </c:if>

    <!-- YouTube Video Grid -->
    <div class="row row-cols-1 row-cols-sm-2 row-cols-md-3 row-cols-xl-4 g-3 g-md-4">
      <c:choose>
        <c:when test="${not empty videos}">
          <c:forEach var="video" items="${videos}">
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
                    <c:when test="${not empty video.poster && video.poster.startsWith('http')}">
                      <img src="${video.poster}" class="yt-thumb-img" alt="${video.title}" loading="lazy"
                           onerror="this.onerror=null; this.src='https://picsum.photos/seed/${video.id}/400/225';">
                    </c:when>
                    <c:when test="${not empty video.poster && video.poster.startsWith('/')}">
                      <img src="${pageContext.request.contextPath}${video.poster}" class="yt-thumb-img" alt="${video.title}" loading="lazy"
                           onerror="this.onerror=null; this.src='https://picsum.photos/seed/${video.id}/400/225';">
                    </c:when>
                    <c:when test="${not empty video.poster}">
                      <img src="${pageContext.request.contextPath}/${video.poster}" class="yt-thumb-img" alt="${video.title}" loading="lazy"
                           onerror="this.onerror=null; this.src='https://picsum.photos/seed/${video.id}/400/225';">
                    </c:when>
                    <c:otherwise>
                      <img src="https://picsum.photos/seed/${video.id}/400/225" class="yt-thumb-img" alt="${video.title}">
                    </c:otherwise>
                  </c:choose>
                  <!-- Duration Badge / Views Badge -->
                  <div class="yt-duration-badge">
                    <i class="bi bi-eye-fill me-1"></i>${video.views != null ? video.views : 0}
                  </div>
                </a>

                <!-- Video Details Info -->
                <div class="yt-video-info">
                  <!-- Author Avatar -->
                  <div class="yt-channel-avatar">
                    <c:choose>
                      <c:when test="${not empty video.userEntity && not empty video.userEntity.name}">
                        ${video.userEntity.name.substring(0,1).toUpperCase()}
                      </c:when>
                      <c:otherwise>Y</c:otherwise>
                    </c:choose>
                  </div>

                  <!-- Details Meta -->
                  <div class="yt-details-meta">
                    <a href="${pageContext.request.contextPath}/video/detail?id=${video.id}" class="text-decoration-none">
                      <h3 class="yt-video-title" title="${video.title}">${video.title}</h3>
                    </a>
                    <a href="#" class="yt-channel-name" onclick="return false;">
                      <span>${video.userEntity != null ? video.userEntity.name : 'YouTube Creator'}</span>
                      <i class="bi bi-check-circle-fill text-secondary" style="font-size: 0.75rem;" title="Xác minh"></i>
                    </a>
                    <div class="yt-video-stats">
                      <span>${video.views != null ? video.views : 0} lượt xem</span>
                      <span class="mx-1">•</span>
                      <span>${video.categoryEnitity != null ? video.categoryEnitity.name : 'Khác'}</span>
                    </div>

                    <!-- Quick Action Buttons -->
                    <div class="yt-card-action-bar">
                      <c:choose>
                        <c:when test="${not empty currentUser}">
                          <a href="${pageContext.request.contextPath}/video/detail?id=${video.id}&action=favorite" class="yt-card-action-btn" title="Yêu thích video">
                            <i class="bi bi-heart-fill text-danger"></i> Thích
                          </a>
                          <a href="${pageContext.request.contextPath}/share?videoId=${video.id}" class="yt-card-action-btn" title="Chia sẻ video">
                            <i class="bi bi-share-fill text-info"></i> Chia sẻ
                          </a>
                        </c:when>
                        <c:otherwise>
                          <a href="${pageContext.request.contextPath}/login" class="yt-card-action-btn" title="Đăng nhập để thích">
                            <i class="bi bi-heart"></i> Thích
                          </a>
                          <a href="${pageContext.request.contextPath}/login" class="yt-card-action-btn" title="Đăng nhập để chia sẻ">
                            <i class="bi bi-share"></i> Chia sẻ
                          </a>
                        </c:otherwise>
                      </c:choose>
                    </div>
                  </div>
                </div>
              </div>
            </div>
          </c:forEach>
        </c:when>
        <c:otherwise>
          <div class="col-12 w-100 py-5 text-center">
            <div class="py-5">
              <i class="bi bi-play-circle-fill text-secondary" style="font-size: 4rem;"></i>
              <h4 class="mt-3 text-white">Không tìm thấy video nào</h4>
              <p class="text-secondary">Hãy thử tìm kiếm từ khoá khác hoặc chọn thể loại khác.</p>
              <a href="${pageContext.request.contextPath}/home" class="btn btn-outline-light mt-2">Xem tất cả video</a>
            </div>
          </div>
        </c:otherwise>
      </c:choose>
    </div>
  </main>

  <!-- Bootstrap Bundle JS -->
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
  
  <!-- Custom JS for Sidebar Toggle -->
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
