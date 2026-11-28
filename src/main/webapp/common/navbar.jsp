<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<header class="yt-header sticky-top">
  <div class="yt-header-left">
    <button class="yt-icon-btn" id="sidebarToggle" title="Menu">
      <i class="bi bi-list"></i>
    </button>
    <a href="${pageContext.request.contextPath}/home" class="yt-brand">
      <span class="yt-brand-logo"><i class="bi bi-youtube"></i></span>
      <span class="yt-brand-name">Anh-Tuýp</span>
      <span class="yt-brand-country">VN</span>
    </a>
  </div>

  <div class="yt-header-center">
    <form action="${pageContext.request.contextPath}/home" method="get" class="yt-search-form">
      <div class="yt-search-box">
        <input type="text" name="q" class="yt-search-input" placeholder="Tìm kiếm" value="${searchQuery}" autocomplete="off">
        <button type="submit" class="yt-search-btn" title="Tìm kiếm">
          <i class="bi bi-search"></i>
        </button>
      </div>
      <button type="button" class="yt-icon-btn yt-mic-btn" title="Tìm kiếm bằng giọng nói" onclick="alert('Tính năng tìm kiếm bằng giọng nói');">
        <i class="bi bi-mic-fill"></i>
      </button>
    </form>
  </div>

  <div class="yt-header-right">
    <c:choose>
      <c:when test="${not empty currentUser}">
        <!-- Nút Tạo video -->
        <c:if test="${currentUser.role == 2}">
          <a href="${pageContext.request.contextPath}/channel/videos" class="yt-create-btn" title="Tạo video mới">
            <i class="bi bi-camera-video"></i>
            <span>Tạo</span>
          </a>
        </c:if>
        
        <!-- Nút Thông báo -->
        <button class="yt-icon-btn position-relative" title="Thông báo">
          <i class="bi bi-bell"></i>
          <span class="position-absolute top-0 start-100 translate-middle badge rounded-pill bg-danger" style="font-size: 0.65rem; padding: 2px 5px;">
            999999+
          </span>
        </button>

        <!-- Dropdown Profile User -->
        <div class="dropdown">
          <button class="yt-avatar-btn p-0 overflow-hidden" type="button" data-bs-toggle="dropdown" aria-expanded="false" title="${currentUser.name}">
            <c:choose>
              <c:when test="${not empty currentUser.avatar && currentUser.avatar.startsWith('http')}">
                <img src="${currentUser.avatar}" class="w-100 h-100 rounded-circle" style="object-fit: cover;" alt="${currentUser.name}">
              </c:when>
              <c:when test="${not empty currentUser.avatar}">
                <img src="${pageContext.request.contextPath}${currentUser.avatar}" class="w-100 h-100 rounded-circle" style="object-fit: cover;" alt="${currentUser.name}">
              </c:when>
              <c:when test="${not empty currentUser.name}">
                <span class="yt-avatar-text">${currentUser.name.substring(0,1).toUpperCase()}</span>
              </c:when>
              <c:otherwise>
                <i class="bi bi-person-fill"></i>
              </c:otherwise>
            </c:choose>
          </button>
          <ul class="dropdown-menu dropdown-menu-end yt-dropdown-menu">
            <li class="px-3 py-2 border-bottom border-secondary">
              <div class="fw-bold text-white">${currentUser.name}</div>
              <div class="small text-secondary">${currentUser.email}</div>
              <c:if test="${currentUser.role == 2}">
                <span class="badge bg-danger mt-1">Channel</span>
              </c:if>
              <c:if test="${currentUser.role == 3}">
                <span class="badge bg-warning text-dark mt-1">Admin</span>
              </c:if>
            </li>
            <li><a class="dropdown-item" href="${pageContext.request.contextPath}/user/profile"><i class="bi bi-person me-2"></i>Kênh của bạn</a></li>
            <li><a class="dropdown-item" href="${pageContext.request.contextPath}/user/favorites"><i class="bi bi-heart me-2"></i>Video đã thích</a></li>
            <c:if test="${currentUser.role == 3}">
              <li><hr class="dropdown-divider"></li>
              <li><a class="dropdown-item text-warning" href="${pageContext.request.contextPath}/admin/categories"><i class="bi bi-shield-lock me-2"></i>Trang Quản trị</a></li>
            </c:if>
            <li><hr class="dropdown-divider"></li>
            <li><a class="dropdown-item text-danger" href="${pageContext.request.contextPath}/logout"><i class="bi bi-box-arrow-right me-2"></i>Đăng xuất</a></li>
          </ul>
        </div>
      </c:when>
      <c:otherwise>
        <a href="${pageContext.request.contextPath}/login" class="yt-btn-signin">
          <i class="bi bi-person-circle"></i> Đăng nhập
        </a>
      </c:otherwise>
    </c:choose>
  </div>
</header>
