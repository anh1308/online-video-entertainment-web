<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!doctype html>
<html lang="vi">
  <head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>YouTube - Kênh đang theo dõi</title>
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
        <h4 class="mb-4 fw-bold text-white"><i class="bi bi-person-heart text-danger me-2"></i>Kênh đang theo dõi</h4>
        
        <div class="row row-cols-1 row-cols-sm-2 row-cols-md-3 row-cols-lg-4 g-4">
          <c:choose>
            <c:when test="${not empty followedChannels}">
              <c:forEach var="channel" items="${followedChannels}">
                <div class="col">
                  <div class="yt-admin-card text-center p-4 h-100 d-flex flex-column justify-content-between align-items-center">
                    <div class="my-3">
                      <div class="avatar-circle bg-danger bg-opacity-20 text-danger d-flex align-items-center justify-content-center rounded-circle mx-auto fs-1 fw-bold border border-danger border-opacity-25" style="width: 84px; height: 84px;">
                        <c:choose>
                          <c:when test="${not empty channel.name}">
                            <c:out value="${channel.name.substring(0, 1).toUpperCase()}" />
                          </c:when>
                          <c:otherwise>
                            C
                          </c:otherwise>
                        </c:choose>
                      </div>
                    </div>
                    <div class="card-body p-0 flex-grow-1 w-100 d-flex flex-column justify-content-center mb-3">
                      <h5 class="text-white fw-bold mb-1 text-truncate" title="${channel.name}"><c:out value="${channel.name}" /></h5>
                      <p class="text-secondary mb-0 text-truncate" style="font-size: 0.85rem;" title="${channel.email}"><c:out value="${channel.email}" /></p>
                    </div>
                    <div class="mt-auto w-100">
                      <form action="${pageContext.request.contextPath}/channel/follow" method="POST" class="d-inline w-100">
                        <input type="hidden" name="channelId" value="${channel.id}">
                        <input type="hidden" name="action" value="unfollow">
                        <button type="submit" class="btn btn-outline-danger btn-sm rounded-pill px-4 py-2 w-100 fw-semibold" onclick="return confirm('Bạn có chắc muốn hủy theo dõi kênh này?')">
                          <i class="bi bi-person-dash-fill me-1"></i>Hủy theo dõi
                        </button>
                      </form>
                    </div>
                  </div>
                </div>
              </c:forEach>
            </c:when>
            <c:otherwise>
              <div class="col-12 text-center py-5">
                <i class="bi bi-people display-3 text-secondary"></i>
                <h4 class="mt-3 text-white">Bạn chưa theo dõi kênh nào</h4>
                <p class="text-secondary">Hãy khám phá các video thú vị và theo dõi những kênh bạn yêu thích.</p>
                <a href="${pageContext.request.contextPath}/home" class="btn btn-danger rounded-pill px-4 py-2 mt-2">
                  <i class="bi bi-compass me-1"></i>Khám phá ngay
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
