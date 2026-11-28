<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!doctype html>
<html lang="vi">
  <head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>YouTube - Đăng ký tài khoản</title>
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
      <div class="yt-auth-wrapper">
        <div class="yt-auth-card">
          <div class="text-center mb-3">
            <span class="text-danger" style="font-size: 2.5rem;"><i class="bi bi-youtube"></i></span>
          </div>
          <h3 class="yt-auth-title">Đăng ký tài khoản YouTube</h3>
          
          <c:if test="${not empty errServices}">
            <div class="alert alert-danger alert-dismissible fade show" role="alert" style="font-size: 0.88rem;">
              <i class="bi bi-exclamation-triangle-fill me-2"></i>${errServices}
              <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
            </div>
          </c:if>

          <form method="post" action="${pageContext.request.contextPath}/register">
            <div class="mb-3">
              <label class="yt-form-label">Email</label>
              <input type="email" class="form-control yt-form-input" name="email" value="${bean.email}" placeholder="example@mail.com" required autocomplete="email">
              <small class="text-danger d-block mt-1">${bean.errors.errEmail}</small>
            </div>
            <div class="mb-3">
              <label class="yt-form-label">Họ và tên</label>
              <input type="text" class="form-control yt-form-input" name="name" value="${bean.name}" placeholder="Nguyễn Văn A" required>
              <small class="text-danger d-block mt-1">${bean.errors.errName}</small>
            </div>
            <div class="mb-4">
              <label class="yt-form-label">Mật khẩu</label>
              <input type="password" class="form-control yt-form-input" name="password" value="${bean.password}" placeholder="••••••••" required>
              <small class="text-danger d-block mt-1">${bean.errors.errPassword}</small>
            </div>
            
            <button type="submit" class="yt-btn-red mb-3">Đăng ký</button>
          </form>

          <div class="text-center mt-2">
            <span class="text-secondary small">Đã có tài khoản? </span>
            <a href="${pageContext.request.contextPath}/login" class="yt-auth-link small ms-1">Đăng nhập ngay</a>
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
