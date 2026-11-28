<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!doctype html>
<html lang="vi">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>YouTube - Chia sẻ video</title>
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

  <!-- Main Content Wrapper -->
  <main class="yt-main-wrapper">
    <div class="yt-auth-wrapper" style="min-height: auto; padding-top: 30px; padding-bottom: 50px;">
      <div class="yt-auth-card" style="max-width: 500px;">
        
        <!-- Header Icon & Video Info -->
        <div class="text-center mb-4">
          <div class="yt-watch-avatar mx-auto mb-2" style="width: 54px; height: 54px; background: rgba(229,57,53,0.15); color: #ff0000; font-size: 1.4rem;">
            <i class="bi bi-share-fill"></i>
          </div>
          <h4 class="yt-auth-title mb-1">Chia sẻ video</h4>
          <div class="text-secondary small d-flex align-items-center justify-content-center gap-1">
            <i class="bi bi-play-circle-fill text-danger"></i>
            <span class="text-white fw-semibold text-truncate" style="max-width: 320px;">${video.title}</span>
          </div>
        </div>

        <form action="${pageContext.request.contextPath}/share" method="post" novalidate>
          <input type="hidden" name="videoId" value="${video.id}" />

          <!-- Ô 1 (Trên): Nhập Email người nhận -->
          <div class="mb-3">
            <label for="emails" class="yt-form-label">
              <i class="bi bi-envelope me-1"></i> Email người nhận
            </label>
            <input type="email" 
                   class="form-control yt-form-input ${not empty bean.errors.errEmails ? 'is-invalid' : ''}" 
                   id="emails" 
                   name="emails" 
                   value="${bean.emails}"
                   placeholder="Nhập email người nhận (ví dụ: friend@gmail.com)..." />
            <c:if test="${not empty bean.errors.errEmails}">
              <div class="text-danger small mt-1"><i class="bi bi-exclamation-circle me-1"></i>${bean.errors.errEmails}</div>
            </c:if>
          </div>

          <!-- Ô 2 (Dưới): Nhập Nội dung tin nhắn -->
          <div class="mb-4">
            <label for="content" class="yt-form-label">
              <i class="bi bi-chat-left-text me-1"></i> Nội dung chia sẻ
            </label>
            <textarea class="form-control yt-form-input ${not empty bean.errors.errContent ? 'is-invalid' : ''}" 
                      id="content" 
                      name="content" 
                      rows="3" 
                      placeholder="Nhập nội dung lời nhắn chia sẻ..." 
                      style="resize: none;">${bean.content}</textarea>
            <c:if test="${not empty bean.errors.errContent}">
              <div class="text-danger small mt-1"><i class="bi bi-exclamation-circle me-1"></i>${bean.errors.errContent}</div>
            </c:if>
          </div>

          <!-- Các nút thao tác gọn gàng bên dưới -->
          <div class="d-flex justify-content-end gap-2 pt-2 border-top border-secondary">
            <a href="${pageContext.request.contextPath}/video/detail?id=${video.id}" class="btn btn-outline-secondary rounded-pill px-4 py-2 fw-semibold">
              <i class="bi bi-arrow-left me-1"></i> Quay lại
            </a>
            <button type="submit" class="btn btn-danger rounded-pill px-4 py-2 fw-semibold">
              <i class="bi bi-send-fill me-1"></i> Gửi chia sẻ
            </button>
          </div>
        </form>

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
