<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<aside class="yt-sidebar" id="ytSidebar">
  <div class="yt-sidebar-content">
    <!-- Top Section -->
    <ul class="yt-nav-list">
      <li class="yt-nav-item">
        <a href="${pageContext.request.contextPath}/home" class="yt-nav-link ${pageContext.request.servletPath == '/home.jsp' && empty param.cat ? 'active' : ''}">
          <i class="bi bi-house-door-fill yt-nav-icon"></i>
          <span class="yt-nav-text">Trang chủ</span>
        </a>
      </li>
      <li class="yt-nav-item">
        <a href="#" class="yt-nav-link" onclick="alert('Tính năng Shorts chỉ tượng trưng huiii!'); return false;">
          <i class="bi bi-lightning-charge-fill yt-nav-icon"></i>
          <span class="yt-nav-text">Shorts</span>
        </a>
      </li>
      <c:if test="${not empty currentUser}">
        <li class="yt-nav-item">
          <a href="${pageContext.request.contextPath}/channel/following" class="yt-nav-link">
            <i class="bi bi-collection-play-fill yt-nav-icon"></i>
            <span class="yt-nav-text">Kênh đăng ký</span>
          </a>
        </li>
      </c:if>
    </ul>

    <hr class="yt-sidebar-divider">

    <!-- User Library Section -->
    <div class="yt-sidebar-section-title">Bạn <i class="bi bi-chevron-right ms-1"></i></div>
    <ul class="yt-nav-list">
      <c:if test="${not empty currentUser}">
        <li class="yt-nav-item">
          <a href="${pageContext.request.contextPath}/user/favorites" class="yt-nav-link">
            <i class="bi bi-heart-fill yt-nav-icon text-danger"></i>
            <span class="yt-nav-text">Video đã thích</span>
          </a>
        </li>
        <li class="yt-nav-item">
          <a href="${pageContext.request.contextPath}/user/profile" class="yt-nav-link">
            <i class="bi bi-person-circle yt-nav-icon"></i>
            <span class="yt-nav-text">Kênh của bạn</span>
          </a>
        </li>
        <c:if test="${currentUser.role == 2 || currentUser.role == 3}">
          <li class="yt-nav-item">
            <a href="${pageContext.request.contextPath}/channel/videos" class="yt-nav-link">
              <i class="bi bi-camera-video-fill yt-nav-icon"></i>
              <span class="yt-nav-text">Quản lý Video</span>
            </a>
          </li>
          <li class="yt-nav-item">
            <a href="${pageContext.request.contextPath}/channel/video-form" class="yt-nav-link">
              <i class="bi bi-cloud-upload-fill yt-nav-icon text-danger"></i>
              <span class="yt-nav-text">Đăng Video</span>
            </a>
          </li>
        </c:if>
      </c:if>
      <c:if test="${empty currentUser}">
        <li class="yt-nav-item">
          <a href="${pageContext.request.contextPath}/login" class="yt-nav-link">
            <i class="bi bi-clock-history yt-nav-icon"></i>
            <span class="yt-nav-text">Video đã xem</span>
          </a>
        </li>
        <li class="yt-nav-item">
          <a href="${pageContext.request.contextPath}/login" class="yt-nav-link">
            <i class="bi bi-heart yt-nav-icon"></i>
            <span class="yt-nav-text">Video đã thích</span>
          </a>
        </li>
      </c:if>
    </ul>

    <!-- Admin Section if Admin -->
    <c:if test="${not empty currentUser && currentUser.role == 3}">
      <hr class="yt-sidebar-divider">
      <div class="yt-sidebar-section-title">Quản trị viên</div>
      <ul class="yt-nav-list">
        <li class="yt-nav-item">
          <a href="${pageContext.request.contextPath}/admin/categories" class="yt-nav-link">
            <i class="bi bi-tags-fill yt-nav-icon"></i>
            <span class="yt-nav-text">Quản lý Thể loại</span>
          </a>
        </li>
        <li class="yt-nav-item">
          <a href="${pageContext.request.contextPath}/admin/videos" class="yt-nav-link">
            <i class="bi bi-film yt-nav-icon"></i>
            <span class="yt-nav-text">Duyệt Video</span>
          </a>
        </li>
        <li class="yt-nav-item">
          <a href="${pageContext.request.contextPath}/admin/users" class="yt-nav-link">
            <i class="bi bi-people-fill yt-nav-icon"></i>
            <span class="yt-nav-text">Quản lý Users</span>
          </a>
        </li>
        <li class="yt-nav-item">
          <a href="${pageContext.request.contextPath}/admin/channel-requests" class="yt-nav-link">
            <i class="bi bi-person-check-fill yt-nav-icon"></i>
            <span class="yt-nav-text">Yêu cầu Channel</span>
          </a>
        </li>
        <li class="yt-nav-item">
          <a href="${pageContext.request.contextPath}/channel/video-form" class="yt-nav-link">
            <i class="bi bi-cloud-upload-fill yt-nav-icon text-danger"></i>
            <span class="yt-nav-text">Đăng Video</span>
          </a>
        </li>
      </ul>
    </c:if>

    <!-- Sign in Callout if not logged in -->
    <c:if test="${empty currentUser}">
      <hr class="yt-sidebar-divider">
      <div class="yt-signin-callout">
        <p>Hãy đăng nhập để thích video, bình luận và đăng ký kênh.</p>
        <a href="${pageContext.request.contextPath}/login" class="yt-btn-signin">
          <i class="bi bi-person-circle"></i> Đăng nhập
        </a>
      </div>
    </c:if>

    <hr class="yt-sidebar-divider">
    <div class="yt-footer-links">
      <p>&copy; 2026 YouTube VN - VideoHub</p>
    </div>
  </div>
</aside>
