<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!doctype html>
<html lang="vi">
  <head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>YouTube - Thông tin tài khoản</title>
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
      <div class="yt-auth-wrapper" style="min-height: auto; padding-top: 30px; padding-bottom: 50px;">
        <div class="yt-auth-card" style="max-width: 580px;">

          <!-- Thông báo thành công/lỗi -->
          <c:if test="${not empty message}">
            <div class="alert alert-success alert-dismissible fade show mb-4" role="alert" style="font-size: 0.88rem;">
              <i class="bi bi-check-circle-fill me-2"></i>${message}
              <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
            </div>
          </c:if>
          <c:if test="${not empty error}">
            <div class="alert alert-danger alert-dismissible fade show mb-4" role="alert" style="font-size: 0.88rem;">
              <i class="bi bi-exclamation-triangle-fill me-2"></i>${error}
              <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
            </div>
          </c:if>

          <!-- Avatar & Header Display -->
          <div class="text-center mb-4">
            <div class="position-relative d-inline-block">
              <c:choose>
                <c:when test="${not empty currentUser.avatar && currentUser.avatar.startsWith('http')}">
                  <img src="${currentUser.avatar}" id="profileAvatarPreview" class="rounded-circle shadow border border-secondary" style="width: 90px; height: 90px; object-fit: cover;" alt="${currentUser.name}">
                </c:when>
                <c:when test="${not empty currentUser.avatar}">
                  <img src="${pageContext.request.contextPath}${currentUser.avatar}" id="profileAvatarPreview" class="rounded-circle shadow border border-secondary" style="width: 90px; height: 90px; object-fit: cover;" alt="${currentUser.name}">
                </c:when>
                <c:otherwise>
                  <div class="yt-watch-avatar mx-auto mb-2 shadow" style="width: 90px; height: 90px; font-size: 2.2rem;">
                    ${currentUser.name != null ? currentUser.name.substring(0,1).toUpperCase() : 'U'}
                  </div>
                </c:otherwise>
              </c:choose>
            </div>
            <h3 class="yt-auth-title mb-1 mt-2">${currentUser.name}</h3>
            <span class="text-secondary small">${currentUser.email}</span>
          </div>

          <!-- ==================== VIEW MODE (MẶC ĐỊNH KHU VỰC XEM) ==================== -->
          <div id="profileViewMode" class="${param.edit == 'true' ? 'd-none' : ''}">
            <div class="mb-3">
              <label class="yt-form-label">Địa chỉ Email</label>
              <input type="text" class="form-control yt-form-input text-secondary" value="${currentUser.email}" readonly>
            </div>

            <div class="mb-3">
              <label class="yt-form-label">Họ và tên</label>
              <input type="text" class="form-control yt-form-input text-white" value="${currentUser.name}" readonly>
            </div>

            <div class="mb-3">
              <label class="yt-form-label d-block">Vai trò</label>
              <div>
                <c:choose>
                  <c:when test="${currentUser.role == 1}"><span class="badge bg-secondary px-3 py-2 text-white">Thành viên (User)</span></c:when>
                  <c:when test="${currentUser.role == 2}"><span class="badge bg-danger px-3 py-2 text-white">Kênh sáng tạo (Channel/Creator)</span></c:when>
                  <c:when test="${currentUser.role == 3}"><span class="badge bg-warning px-3 py-2 text-dark font-weight-bold">Quản trị viên (Admin)</span></c:when>
                </c:choose>
              </div>
            </div>

            <div class="mb-4">
              <label class="yt-form-label d-block">Trạng thái tài khoản</label>
              <div>
                <c:choose>
                  <c:when test="${currentUser.status == 1}"><span class="badge bg-success px-3 py-2 text-white"><i class="bi bi-patch-check me-1"></i>Đang hoạt động</span></c:when>
                  <c:otherwise><span class="badge bg-danger px-3 py-2 text-white"><i class="bi bi-lock me-1"></i>Bị khoá</span></c:otherwise>
                </c:choose>
              </div>
            </div>

            <!-- Thông báo yêu cầu Creator nếu có -->
            <c:if test="${currentUser.role == 1}">
              <c:if test="${currentUser.channelRequestStatus == 1}">
                <div class="alert alert-info border-0 rounded-3 mb-4" style="background-color: rgba(13,202,240,0.15); color: #0dcaf0; font-size: 0.88rem;">
                  <i class="bi bi-hourglass-split me-2"></i>Yêu cầu đăng ký Channel đang chờ Admin phê duyệt.
                </div>
              </c:if>
              <c:if test="${currentUser.channelRequestStatus == 3}">
                <div class="alert alert-warning border-0 rounded-3 mb-4" style="background-color: rgba(255,193,7,0.15); color: #ffc107; font-size: 0.88rem;">
                  <i class="bi bi-exclamation-triangle-fill me-2"></i>Yêu cầu Channel trước đó đã bị từ chối. Bạn có thể bấm Chỉnh sửa để yêu cầu lại.
                </div>
              </c:if>
            </c:if>
            <c:if test="${currentUser.role == 2}">
              <div class="alert alert-success border-0 rounded-3 mb-4" style="background-color: rgba(25,135,84,0.15); color: #2eca8b; font-size: 0.88rem;">
                <i class="bi bi-check-circle-fill me-2"></i>Tài khoản của bạn đã là <strong>Channel</strong>. Bạn có quyền tải lên video tại mục Studio.
              </div>
            </c:if>

            <hr class="border-secondary my-4">

            <!-- Nút Chỉnh sửa ở cuối View Mode -->
            <button type="button" class="btn btn-warning w-100 py-2 fw-semibold text-dark rounded-3" onclick="enableEditMode()">
              <i class="bi bi-pencil-square me-2"></i>Chỉnh sửa thông tin
            </button>
          </div>

          <!-- ==================== EDIT MODE (CHẾ ĐỘ CHỈNH SỬA) ==================== -->
          <form id="profileEditMode" action="${pageContext.request.contextPath}/user/profile" method="post" enctype="multipart/form-data" class="${param.edit == 'true' ? '' : 'd-none'}">
            <input type="hidden" name="action" value="update">

            <!-- Thay đổi Avatar -->
            <div class="mb-4 p-3 rounded-3" style="background-color: rgba(255,255,255,0.04); border: 1px dashed rgba(255,255,255,0.15);">
              <label class="yt-form-label text-warning mb-2"><i class="bi bi-camera me-1"></i>Thay đổi ảnh đại diện (Avatar)</label>
              <input type="file" name="avatarFile" class="form-control yt-form-input" accept="image/*">
              <small class="text-secondary d-block mt-2"><i class="bi bi-info-circle me-1"></i>Định dạng hỗ trợ: .jpg, .png, .gif, .webp</small>
            </div>

            <!-- Thay đổi Họ và tên -->
            <div class="mb-3">
              <label class="yt-form-label"><i class="bi bi-person me-1"></i>Họ và tên</label>
              <input type="text" name="name" class="form-control yt-form-input" value="${currentUser.name}" placeholder="Nhập họ và tên mới..." required>
            </div>

            <div class="mb-3">
              <label class="yt-form-label text-secondary">Địa chỉ Email (Không được đổi)</label>
              <input type="text" class="form-control yt-form-input text-secondary" value="${currentUser.email}" readonly style="opacity: 0.6;">
            </div>

            <!-- Vai trò & Yêu cầu Creator (Chỉ dành cho User thường) -->
            <c:choose>
              <c:when test="${currentUser.role == 1}">
                <div class="mb-4 p-3 rounded-3" style="background-color: rgba(229,57,53,0.1); border: 1px solid rgba(229,57,53,0.3);">
                  <div class="form-check form-switch">
                    <input class="form-check-input bg-danger border-danger" type="checkbox" name="requestChannel" value="1" id="requestChannelCheck"
                           ${(currentUser.channelRequestStatus == 1) ? 'checked disabled' : ''}>
                    <label class="form-check-label text-white fw-semibold" for="requestChannelCheck">
                      Gửi yêu cầu nâng cấp làm Kênh sáng tạo (Creator / Channel)
                    </label>
                  </div>
                  <small class="text-secondary d-block mt-1">Tích chọn vào đây để đăng ký tải lên video riêng của bạn trên hệ thống YouTube.</small>
                </div>
              </c:when>
              <c:otherwise>
                <div class="mb-4 text-secondary small">
                  <i class="bi bi-info-circle me-1"></i>Tài khoản ${currentUser.role == 2 ? 'Creator Channel' : 'Admin'} được phép thay đổi Tên hiển thị và Ảnh đại diện huii!.
                </div>
              </c:otherwise>
            </c:choose>

            <hr class="border-secondary my-4">

            <!-- Nút Lưu & Hủy ở cuối Edit Mode -->
            <div class="d-flex gap-2">
              <button type="submit" class="yt-btn-red flex-fill py-2">
                <i class="bi bi-check-circle-fill me-2"></i>Lưu thay đổi
              </button>
              <button type="button" class="btn btn-outline-secondary py-2 px-4" onclick="cancelEditMode()">
                <i class="bi bi-x-circle me-1"></i>Hủy
              </button>
            </div>
          </form>

        </div>
      </div>
    </main>

    <!-- Bootstrap Bundle JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

    <!-- JS Chuyển đổi giữa Chế độ Xem và Chế độ Chỉnh sửa -->
    <script>
      function enableEditMode() {
        document.getElementById('profileViewMode').classList.add('d-none');
        document.getElementById('profileEditMode').classList.remove('d-none');
      }

      function cancelEditMode() {
        document.getElementById('profileEditMode').classList.add('d-none');
        document.getElementById('profileViewMode').classList.remove('d-none');
      }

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
