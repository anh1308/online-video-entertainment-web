<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!doctype html>
<html lang="vi">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>YouTube - ${video.title}</title>
  <!-- Bootstrap CSS -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <!-- Bootstrap Icons -->
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
  <!-- Google Fonts -->
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
  <!-- Custom Style -->
  <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
  <style>
    .yt-watch-player-wrap {
      width: 100%;
      aspect-ratio: 16 / 9;
      background: #000;
      border-radius: 12px;
      overflow: hidden;
      box-shadow: 0 4px 20px rgba(0,0,0,0.5);
    }
    .yt-watch-player-wrap video {
      width: 100%;
      height: 100%;
      object-fit: contain;
    }
    .yt-watch-title {
      font-size: 1.25rem;
      font-weight: 700;
      color: #f1f1f1;
      margin-top: 14px;
      margin-bottom: 12px;
      line-height: 1.4;
    }
    .yt-watch-channel-bar {
      display: flex;
      align-items: center;
      justify-content: space-between;
      flex-wrap: wrap;
      gap: 16px;
      padding-bottom: 16px;
      border-bottom: 1px solid rgba(255,255,255,0.1);
    }
    .yt-watch-avatar {
      width: 40px;
      height: 40px;
      border-radius: 50%;
      background: linear-gradient(135deg, #e53935, #ff6b6b);
      display: flex;
      align-items: center;
      justify-content: center;
      font-weight: 700;
      color: white;
      font-size: 1rem;
    }
    .yt-watch-desc-box {
      background-color: #272727;
      border-radius: 12px;
      padding: 14px 16px;
      margin-top: 16px;
      color: #f1f1f1;
      font-size: 0.9rem;
    }
    .yt-rec-card {
      display: flex;
      gap: 10px;
      text-decoration: none;
      color: #f1f1f1;
      border-radius: 8px;
      padding: 4px;
      transition: background-color 0.2s ease;
    }
    .yt-rec-card:hover {
      background-color: rgba(255,255,255,0.1);
      color: #fff;
    }
    .yt-rec-thumb-wrap {
      width: 160px;
      aspect-ratio: 16 / 9;
      background: #1f1f1f;
      border-radius: 8px;
      overflow: hidden;
      position: relative;
      flex-shrink: 0;
    }
    .yt-rec-thumb-img {
      width: 100%;
      height: 100%;
      object-fit: cover;
      color: transparent;
    }
    .yt-rec-title {
      font-size: 0.88rem;
      font-weight: 600;
      line-height: 1.3;
      margin-bottom: 4px;
      display: -webkit-box;
      -webkit-line-clamp: 2;
      -webkit-box-orient: vertical;
      overflow: hidden;
      color: #f1f1f1;
    }
    .yt-rec-meta {
      font-size: 0.78rem;
      color: #aaaaaa;
    }
  </style>
</head>
<body>

  <!-- Top Navbar Component -->
  <jsp:include page="/common/navbar.jsp" />

  <!-- Left Sidebar Component -->
  <jsp:include page="/common/sidebar.jsp" />

  <!-- Main Content Wrapper -->
  <main class="yt-main-wrapper">
    <div class="container-fluid pt-3">
      <div class="row g-4">
        
        <!-- Left: Main Video Section -->
        <div class="col-lg-8 col-xl-8">
          <!-- Video Player -->
          <div class="yt-watch-player-wrap">
            <c:set var="posterUrl" value="" />
            <c:choose>
              <c:when test="${not empty video.thumbnailURL && video.thumbnailURL.startsWith('http')}">
                <c:set var="posterUrl" value="${video.thumbnailURL}" />
              </c:when>
              <c:when test="${not empty video.thumbnailURL && video.thumbnailURL.startsWith('/')}">
                <c:set var="posterUrl" value="${pageContext.request.contextPath}${video.thumbnailURL}" />
              </c:when>
              <c:when test="${not empty video.thumbnailURL}">
                <c:set var="posterUrl" value="${pageContext.request.contextPath}/${video.thumbnailURL}" />
              </c:when>
            </c:choose>

            <c:choose>
              <c:when test="${video.videoURL.startsWith('http')}">
                <video src="${video.videoURL}" poster="${posterUrl}" controls autoplay></video>
              </c:when>
              <c:when test="${video.videoURL.startsWith('/')}">
                <video src="${pageContext.request.contextPath}${video.videoURL}" poster="${posterUrl}" controls autoplay></video>
              </c:when>
              <c:otherwise>
                <video src="${pageContext.request.contextPath}/${video.videoURL}" poster="${posterUrl}" controls autoplay></video>
              </c:otherwise>
            </c:choose>
          </div>

          <!-- Video Title -->
          <h1 class="yt-watch-title">${video.title}</h1>

          <!-- Channel & Action Buttons Bar -->
          <div class="yt-watch-channel-bar">
            <!-- Channel Info -->
            <div class="d-flex align-items-center gap-3">
              <div class="yt-watch-avatar">
                <c:choose>
                  <c:when test="${not empty video.userEntity && not empty video.userEntity.name}">
                    ${video.userEntity.name.substring(0,1).toUpperCase()}
                  </c:when>
                  <c:otherwise>Y</c:otherwise>
                </c:choose>
              </div>
              <div>
                <div class="fw-bold text-white fs-6">
                  ${video.userEntity != null ? video.userEntity.name : 'YouTube Creator'}
                  <i class="bi bi-check-circle-fill text-secondary ms-1" style="font-size: 0.75rem;"></i>
                </div>
                <div class="text-secondary" style="font-size: 0.78rem;">Channel sáng tạo</div>
              </div>

              <!-- Follow / Unfollow Button -->
              <c:if test="${not empty currentUser && currentUser.id != video.userEntity.id}">
                <form action="${pageContext.request.contextPath}/channel/follow" method="post" class="ms-2">
                  <input type="hidden" name="channelId" value="${video.userEntity.id}" />
                  <c:choose>
                    <c:when test="${isFollowingChannel}">
                      <button type="submit" name="action" value="unfollow" class="btn btn-secondary btn-sm rounded-pill px-3 fw-semibold">
                        <i class="bi bi-person-dash-fill me-1"></i>Đã theo dõi
                      </button>
                    </c:when>
                    <c:otherwise>
                      <button type="submit" name="action" value="follow" class="btn btn-light btn-sm rounded-pill px-3 fw-semibold">
                        <i class="bi bi-person-plus-fill me-1"></i>Theo dõi
                      </button>
                    </c:otherwise>
                  </c:choose>
                </form>
              </c:if>
            </div>

            <!-- Like, Share, Category Badges -->
            <div class="d-flex align-items-center gap-2">
              <c:choose>
                <c:when test="${not empty currentUser}">
                  <a href="${pageContext.request.contextPath}/video/detail?id=${video.id}&action=favorite" 
                     class="btn ${isFavorited ? 'btn-danger' : 'btn-outline-light'} btn-sm rounded-pill px-3 fw-semibold">
                    <i class="bi ${isFavorited ? 'bi-heart-fill' : 'bi-heart'} me-1"></i>
                    ${isFavorited ? 'Đã thích' : 'Thích'}
                  </a>
                  <a href="${pageContext.request.contextPath}/share?videoId=${video.id}" class="btn btn-outline-light btn-sm rounded-pill px-3 fw-semibold">
                    <i class="bi bi-share me-1"></i>Chia sẻ
                  </a>
                </c:when>
                <c:otherwise>
                  <a href="${pageContext.request.contextPath}/login" class="btn btn-outline-light btn-sm rounded-pill px-3 fw-semibold">
                    <i class="bi bi-heart me-1"></i>Thích
                  </a>
                  <a href="${pageContext.request.contextPath}/login" class="btn btn-outline-light btn-sm rounded-pill px-3 fw-semibold">
                    <i class="bi bi-share me-1"></i>Chia sẻ
                  </a>
                </c:otherwise>
              </c:choose>
              <span class="badge bg-secondary rounded-pill px-3 py-2">
                <i class="bi bi-tag me-1"></i>${video.categoryEnitity != null ? video.categoryEnitity.name : 'Khác'}
              </span>
            </div>
          </div>

          <!-- YouTube Video Description Box -->
          <div class="yt-watch-desc-box">
            <div class="fw-bold mb-2 text-white">
              <span>${video.views != null ? video.views : 0} lượt xem</span>
              <span class="mx-2">•</span>
              <span>Thể loại: ${video.categoryEnitity != null ? video.categoryEnitity.name : 'Chưa phân loại'}</span>
            </div>
            <div class="text-white-50" style="white-space: pre-wrap; line-height: 1.5;">${not empty video.description ? video.description : 'Không có mô tả cho video này.'}</div>
          </div>

          <!-- YouTube Comments Section -->
          <div class="yt-comments-section mt-4 pt-2">
            <h5 class="fw-bold text-white mb-3">
              <i class="bi bi-chat-left-text me-2 text-danger"></i>
              Bình luận <span class="text-secondary font-weight-normal" style="font-size: 0.95rem;">(${comments != null ? comments.size() : 0})</span>
            </h5>

            <!-- Form thêm bình luận -->
            <c:choose>
              <c:when test="${not empty currentUser}">
                <form action="${pageContext.request.contextPath}/comment" method="post" class="mb-4">
                  <input type="hidden" name="action" value="add">
                  <input type="hidden" name="videoId" value="${video.id}">
                  <div class="d-flex gap-3">
                    <div class="yt-watch-avatar flex-shrink-0 overflow-hidden" style="width: 40px; height: 40px;">
                      <c:choose>
                        <c:when test="${not empty currentUser.avatar && currentUser.avatar.startsWith('http')}">
                          <img src="${currentUser.avatar}" class="w-100 h-100 rounded-circle" style="object-fit: cover;">
                        </c:when>
                        <c:when test="${not empty currentUser.avatar}">
                          <img src="${pageContext.request.contextPath}${currentUser.avatar}" class="w-100 h-100 rounded-circle" style="object-fit: cover;">
                        </c:when>
                        <c:when test="${not empty currentUser.name}">
                          ${currentUser.name.substring(0,1).toUpperCase()}
                        </c:when>
                        <c:otherwise>U</c:otherwise>
                      </c:choose>
                    </div>
                    <div class="flex-grow-1">
                      <textarea name="content" class="form-control bg-dark text-white border-secondary" 
                                rows="2" placeholder="Viết bình luận công khai..." required
                                style="border-radius: 10px; resize: none;"></textarea>
                      <div class="d-flex justify-content-end mt-2">
                        <button type="submit" class="btn btn-danger btn-sm rounded-pill px-4 fw-semibold">
                          Bình luận
                        </button>
                      </div>
                    </div>
                  </div>
                </form>
              </c:when>
              <c:otherwise>
                <div class="p-3 mb-4 rounded-3 text-center" style="background-color: #272727;">
                  <span class="text-secondary">Hãy </span>
                  <a href="${pageContext.request.contextPath}/login" class="text-danger fw-semibold text-decoration-none">Đăng nhập</a>
                  <span class="text-secondary"> để tham gia bình luận video này.</span>
                </div>
              </c:otherwise>
            </c:choose>

            <!-- Danh sách bình luận -->
            <div class="yt-comment-list d-flex flex-column gap-3">
              <c:choose>
                <c:when test="${not empty comments}">
                  <c:forEach var="c" items="${comments}">
                    <div class="d-flex gap-3 p-2 rounded-3" id="comment-box-${c.id}" style="background: rgba(255,255,255,0.03);">
                      <div class="yt-watch-avatar flex-shrink-0 overflow-hidden" style="width: 36px; height: 36px; font-size: 0.85rem;">
                        <c:choose>
                          <c:when test="${not empty c.user && not empty c.user.avatar && c.user.avatar.startsWith('http')}">
                            <img src="${c.user.avatar}" class="w-100 h-100 rounded-circle" style="object-fit: cover;">
                          </c:when>
                          <c:when test="${not empty c.user && not empty c.user.avatar}">
                            <img src="${pageContext.request.contextPath}${c.user.avatar}" class="w-100 h-100 rounded-circle" style="object-fit: cover;">
                          </c:when>
                          <c:when test="${not empty c.user && not empty c.user.name}">
                            ${c.user.name.substring(0,1).toUpperCase()}
                          </c:when>
                          <c:otherwise>U</c:otherwise>
                        </c:choose>
                      </div>
                      <div class="flex-grow-1">
                        <div class="d-flex align-items-center justify-content-between">
                          <div class="fw-bold text-white" style="font-size: 0.9rem;">
                            ${c.user.name}
                          </div>
                          <!-- CHỈ chính tác giả comment mới được Sửa / Xoá -->
                          <c:if test="${not empty currentUser && currentUser.id == c.user.id}">
                            <div class="dropdown">
                              <button class="btn btn-link text-secondary p-0 text-decoration-none" type="button" data-bs-toggle="dropdown" aria-expanded="false">
                                <i class="bi bi-three-dots-vertical"></i>
                              </button>
                              <ul class="dropdown-menu dropdown-menu-end dropdown-menu-dark">
                                <li>
                                  <button class="dropdown-item text-warning" type="button" onclick="toggleEditComment('${c.id}')">
                                    <i class="bi bi-pencil me-2"></i>Sửa
                                  </button>
                                </li>
                                <li>
                                  <form action="${pageContext.request.contextPath}/comment" method="post" style="display:inline;">
                                    <input type="hidden" name="action" value="delete">
                                    <input type="hidden" name="commentId" value="${c.id}">
                                    <input type="hidden" name="videoId" value="${video.id}">
                                    <button type="submit" class="dropdown-item text-danger" onclick="return confirm('Bạn có chắc chắn muốn xoá bình luận này?');">
                                      <i class="bi bi-trash me-2"></i>Xoá
                                    </button>
                                  </form>
                                </li>
                              </ul>
                            </div>
                          </c:if>
                        </div>

                        <!-- Nội dung comment -->
                        <div class="text-white-50 mt-1" id="comment-text-${c.id}" style="font-size: 0.9rem; white-space: pre-wrap;">${c.content}</div>

                        <!-- Form chỉnh sửa comment (ẩn mặc định) -->
                        <c:if test="${not empty currentUser && currentUser.id == c.user.id}">
                          <form action="${pageContext.request.contextPath}/comment" method="post" id="edit-form-${c.id}" class="d-none mt-2">
                            <input type="hidden" name="action" value="edit">
                            <input type="hidden" name="commentId" value="${c.id}">
                            <input type="hidden" name="videoId" value="${video.id}">
                            <textarea name="content" class="form-control bg-dark text-white border-secondary mb-2" rows="2" required>${c.content}</textarea>
                            <div class="d-flex gap-2 justify-content-end">
                              <button type="button" class="btn btn-outline-secondary btn-sm rounded-pill" onclick="toggleEditComment('${c.id}')">Hủy</button>
                              <button type="submit" class="btn btn-warning btn-sm rounded-pill text-dark fw-semibold">Lưu thay đổi</button>
                            </div>
                          </form>
                        </c:if>
                      </div>
                    </div>
                  </c:forEach>
                </c:when>
                <c:otherwise>
                  <div class="text-secondary text-center py-3" style="font-size: 0.9rem;">
                    Chưa có bình luận nào. Hãy là người đầu tiên bình luận!
                  </div>
                </c:otherwise>
              </c:choose>
            </div>
          </div>
        </div>

        <!-- Right: Suggested Videos Sidebar -->
        <div class="col-lg-4 col-xl-4">
          <h5 class="fw-bold text-white mb-3" style="font-size: 1.05rem;">Video đề xuất</h5>
          
          <c:choose>
            <c:when test="${not empty recommendations}">
              <div class="d-flex flex-column gap-2">
                <c:forEach var="rec" items="${recommendations}">
                  <a href="${pageContext.request.contextPath}/video/detail?id=${rec.id}" class="yt-rec-card">
                    <div class="yt-rec-thumb-wrap">
                      <c:choose>
                        <c:when test="${not empty rec.thumbnailURL && rec.thumbnailURL.startsWith('http')}">
                          <img src="${rec.thumbnailURL}" class="yt-rec-thumb-img" alt="${rec.title}" loading="lazy"
                               onerror="this.onerror=null; this.src='https://picsum.photos/seed/${rec.id}/300/168';">
                        </c:when>
                        <c:when test="${not empty rec.thumbnailURL && rec.thumbnailURL.startsWith('/')}">
                          <img src="${pageContext.request.contextPath}${rec.thumbnailURL}" class="yt-rec-thumb-img" alt="${rec.title}" loading="lazy"
                               onerror="this.onerror=null; this.src='https://picsum.photos/seed/${rec.id}/300/168';">
                        </c:when>
                        <c:when test="${not empty rec.thumbnailURL}">
                          <img src="${pageContext.request.contextPath}/${rec.thumbnailURL}" class="yt-rec-thumb-img" alt="${rec.title}" loading="lazy"
                               onerror="this.onerror=null; this.src='https://picsum.photos/seed/${rec.id}/300/168';">
                        </c:when>
                        <c:when test="${not empty rec.poster && rec.poster.startsWith('http')}">
                          <img src="${rec.poster}" class="yt-rec-thumb-img" alt="${rec.title}" loading="lazy"
                               onerror="this.onerror=null; this.src='https://picsum.photos/seed/${rec.id}/300/168';">
                        </c:when>
                        <c:otherwise>
                          <img src="https://picsum.photos/seed/${rec.id}/300/168" class="yt-rec-thumb-img" alt="${rec.title}">
                        </c:otherwise>
                      </c:choose>
                    </div>
                    <div class="flex-grow-1 min-w-0">
                      <h6 class="yt-rec-title" title="${rec.title}">${rec.title}</h6>
                      <div class="yt-rec-meta">${rec.userEntity != null ? rec.userEntity.name : 'YouTube Creator'}</div>
                      <div class="yt-rec-meta">${rec.views != null ? rec.views : 0} lượt xem • ${rec.categoryEnitity != null ? rec.categoryEnitity.name : 'Khác'}</div>
                    </div>
                  </a>
                </c:forEach>
              </div>
            </c:when>
            <c:otherwise>
              <div class="text-center text-secondary py-4">
                <i class="bi bi-film display-6 d-block mb-2"></i>
                Không có video đề xuất khác.
              </div>
            </c:otherwise>
          </c:choose>
        </div>

      </div>
    </div>
  </main>

  <!-- Bootstrap Bundle JS -->
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

  <!-- Toggle Edit Comment JS -->
  <script>
    function toggleEditComment(id) {
      const textEl = document.getElementById('comment-text-' + id);
      const formEl = document.getElementById('edit-form-' + id);
      if (textEl && formEl) {
        textEl.classList.toggle('d-none');
        formEl.classList.toggle('d-none');
      }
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
