<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>YouTube Studio - ${isEdit ? "Sửa video" : "Tải lên video mới"}</title>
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
            <div class="row g-4 justify-content-center">
                <!-- Creator Sub-Sidebar -->
                <div class="col-lg-3 col-xl-2">
                    <div class="yt-admin-sidebar">
                        <h5 class="fw-bold text-white border-bottom border-secondary pb-3 mb-3">
                            <i class="bi bi-camera-video-fill text-danger me-2"></i>YouTube Studio
                        </h5>
                        <div class="nav flex-column">
                            <a href="${pageContext.request.contextPath}/channel/videos" class="yt-admin-nav-item">
                                <i class="bi bi-play-btn-fill"></i> Danh sách Video
                            </a>
                            <a href="${pageContext.request.contextPath}/channel/video-form" class="yt-admin-nav-item active">
                                <i class="bi bi-plus-circle-fill"></i> Tải lên Video Mới
                            </a>
                            <a href="${pageContext.request.contextPath}/user/profile" class="yt-admin-nav-item">
                                <i class="bi bi-person-circle"></i> Kênh của tôi
                            </a>
                        </div>
                    </div>
                </div>

                <!-- Main Form Area -->
                <div class="col-lg-9 col-xl-10">
                    <div class="yt-admin-card">
                        <div class="d-flex align-items-center border-bottom border-secondary pb-3 mb-4">
                            <i class="bi bi-cloud-arrow-up-fill text-danger fs-2 me-3"></i>
                            <h3 class="fw-bold text-white m-0">${isEdit ? "Chỉnh sửa thông tin video" : "Tải lên video mới"}</h3>
                        </div>

                        <c:if test="${not empty error}">
                            <div class="alert alert-danger alert-dismissible fade show d-flex align-items-center mb-4" role="alert">
                                <i class="bi bi-exclamation-triangle-fill me-2"></i>
                                <div>${error}</div>
                                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                            </div>
                        </c:if>

                        <form method="post" enctype="multipart/form-data" class="row g-4">
                            <c:if test="${isEdit}">
                                <input type="hidden" name="id" value="${bean.id}" />
                            </c:if>
                            
                            <div class="col-12">
                                <label class="yt-form-label" for="title"><i class="bi bi-pencil me-1"></i>Tiêu đề video</label>
                                <input type="text" class="form-control yt-form-input ${not empty bean.errors.errTitle ? 'is-invalid' : ''}" id="title" name="title" value="${bean.title}" placeholder="Nhập tiêu đề video đầy đủ..." required />
                                <c:if test="${not empty bean.errors.errTitle}">
                                    <div class="invalid-feedback d-block">${bean.errors.errTitle}</div>
                                </c:if>
                            </div>

                            <div class="col-12">
                                <label class="yt-form-label" for="desc"><i class="bi bi-justify-left me-1"></i>Mô tả chi tiết</label>
                                <textarea class="form-control yt-form-input ${not empty bean.errors.errDesc ? 'is-invalid' : ''}" id="desc" name="desc" rows="4" placeholder="Mô tả nội dung video của bạn..." required>${bean.desc}</textarea>
                                <c:if test="${not empty bean.errors.errDesc}">
                                    <div class="invalid-feedback d-block">${bean.errors.errDesc}</div>
                                </c:if>
                            </div>

                            <div class="col-md-6">
                                <label class="yt-form-label" for="category"><i class="bi bi-tag me-1"></i>Danh mục thể loại</label>
                                <select class="form-select yt-form-input ${not empty bean.errors.errCategory ? 'is-invalid' : ''}" id="category" name="category" required>
                                    <option value="">-- Chọn danh mục --</option>
                                    <c:forEach var="c" items="${categories}">
                                        <option value="${c.id}" ${c.id == bean.category ? 'selected' : ''}>${c.name}</option>
                                    </c:forEach>
                                </select>
                                <c:if test="${not empty bean.errors.errCategory}">
                                    <div class="invalid-feedback d-block">${bean.errors.errCategory}</div>
                                </c:if>
                            </div>

                            <div class="col-md-6">
                                <label class="yt-form-label" for="status"><i class="bi bi-eye me-1"></i>Chế độ / Trạng thái</label>
                                <select class="form-select yt-form-input ${not empty bean.errors.errStatus ? 'is-invalid' : ''}" id="status" name="status" required>
                                    <%-- Admin: chỉ có Đăng ngay (3) và Lưu nháp (2) --%>
                                    <c:choose>
                                        <c:when test="${currentUser.role == 3}">
                                            <option value="3" ${bean.status == 3 || bean.status == 0 ? 'selected' : ''}> Đăng ngay</option>
                                            <option value="2" ${bean.status == 2 ? 'selected' : ''}>📝 Lưu nháp</option>
                                        </c:when>
                                        <c:otherwise>
                                            <option value="1" ${bean.status == 1 || bean.status == 0 ? 'selected' : ''}>🕐 Chờ phê duyệt công khai</option>
                                            <option value="2" ${bean.status == 2 ? 'selected' : ''}>📝 Lưu làm bản nháp</option>
                                        </c:otherwise>
                                    </c:choose>
                                </select>
                                <c:if test="${not empty bean.errors.errStatus}">
                                    <div class="invalid-feedback d-block">${bean.errors.errStatus}</div>
                                </c:if>
                            </div>

                            <div class="col-md-6">
                                <label class="yt-form-label" for="video"><i class="bi bi-file-earmark-play me-1"></i>Chọn File Video</label>
                                <input type="file" class="form-control yt-form-input ${not empty bean.errors.errVideo ? 'is-invalid' : ''}" id="video" name="video" ${isEdit ? '' : 'required'} accept="video/*" />
                                <c:if test="${not empty bean.errors.errVideo}">
                                    <div class="invalid-feedback d-block">${bean.errors.errVideo}</div>
                                </c:if>
                                <small class="text-secondary mt-1 d-block"><i class="bi bi-info-circle me-1"></i>Định dạng hỗ trợ: .mp4, .webm</small>
                            </div>

                            <div class="col-md-6">
                                <label class="yt-form-label" for="image"><i class="bi bi-image me-1"></i>Chọn Ảnh Thumbnail</label>
                                <input type="file" class="form-control yt-form-input ${not empty bean.errors.errImage ? 'is-invalid' : ''}" id="image" name="image" ${isEdit ? '' : 'required'} accept="image/*" />
                                <c:if test="${not empty bean.errors.errImage}">
                                    <div class="invalid-feedback d-block">${bean.errors.errImage}</div>
                                </c:if>
                                <small class="text-secondary mt-1 d-block"><i class="bi bi-info-circle me-1"></i>Định dạng hỗ trợ: .jpg, .png</small>
                            </div>

                            <div class="col-12 mt-4 border-top border-secondary pt-3 d-flex justify-content-end gap-2">
                                <a href="${pageContext.request.contextPath}/channel/videos" class="btn btn-outline-secondary rounded-pill px-4">
                                    <i class="bi bi-arrow-left me-1"></i>Hủy / Quay lại
                                </a>
                                <button type="submit" class="btn btn-danger rounded-pill px-4 fw-semibold">
                                    <i class="bi ${isEdit ? 'bi-check-circle' : 'bi-plus-circle'} me-1"></i>
                                    ${isEdit ? "Cập nhật video" : "Đăng tải video"}
                                </button>
                            </div>
                        </form>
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
