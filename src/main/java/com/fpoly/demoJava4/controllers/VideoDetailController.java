package com.fpoly.demoJava4.controllers;

import java.io.IOException;
import java.util.List;

import com.fpoly.demoJava4.config.AuthHelper;
import com.fpoly.demoJava4.dao.FavoriteDAO;
import com.fpoly.demoJava4.dao.VideoDAO;
import com.fpoly.demoJava4.entities.FavoriteEntity;
import com.fpoly.demoJava4.entities.UserEntity;
import com.fpoly.demoJava4.entities.VideoEntity;
import com.fpoly.demoJava4.services.UserService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/video/detail")
public class VideoDetailController extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private final UserService userService = new UserService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        UserEntity currentUser = AuthHelper.getCurrentUser(req);
        req.setAttribute("currentUser", currentUser);

        String idStr = req.getParameter("id");
        if (idStr == null || idStr.isEmpty()) {
            resp.sendRedirect(req.getContextPath() + "/home");
            return;
        }
        int id = Integer.parseInt(idStr);
        VideoDAO videoDAO = new VideoDAO();
        VideoEntity video = videoDAO.getVideoById(id);
        if (video == null) {
            resp.sendRedirect(req.getContextPath() + "/home");
            return;
        }
        int videoStatus = video.getStatus(); // Lấy từ cột approval_status
        int userRole = (currentUser != null) ? currentUser.getRole() : 0;

        // In log để kiểm tra chính xác giá trị
        System.out.println(">>> DEBUG: Video ID = " + id);
        System.out.println(">>> DEBUG: Video Status = " + videoStatus);
        System.out.println(">>> DEBUG: User Role = " + userRole);

        // LOGIC ĐÚNG: 
        // Nếu Video KHÔNG PHẢI đã duyệt (khác 3) 
        // VÀ người dùng KHÔNG PHẢI Admin (khác 3)
        if (videoStatus != 3 && userRole != 3) {
            System.out.println(">>> DEBUG: ĐÃ CHẶN TRUY CẬP!");
            resp.sendRedirect(req.getContextPath() + "/home");
            return;
        }

        // Increment view count
        video.setViews(video.getViews() + 1);
        videoDAO.update(video);

        // Follow status (if user follows the video's channel)
        boolean isFollowingChannel = false;
        if (currentUser != null && video.getUserEntity() != null) {
            isFollowingChannel = userService.isFollowing(currentUser.getId(), video.getUserEntity().getId());
        }
        req.setAttribute("isFollowingChannel", isFollowingChannel);

        String action = req.getParameter("action");
        if ("favorite".equals(action)) {
            if (currentUser == null) {
                resp.sendRedirect(req.getContextPath() + "/login");
                return;
            }
            FavoriteDAO favoriteDAO = new FavoriteDAO();
            boolean isFav = favoriteDAO.isFavorited(currentUser.getId(), id);
            if (isFav) {
                favoriteDAO.remove(currentUser.getId(), id);
            } else {
                FavoriteEntity fav = new FavoriteEntity();
                fav.setUser(currentUser);
                fav.setVideo(video);
                favoriteDAO.add(fav);
            }
            resp.sendRedirect(req.getContextPath() + "/video/detail?id=" + id);
            return;
        }

        // Check if current user favorited this video
        boolean isFavorited = false;
        if (currentUser != null) {
            FavoriteDAO favoriteDAO = new FavoriteDAO();
            isFavorited = favoriteDAO.isFavorited(currentUser.getId(), id);
        }

        req.setAttribute("video", video);
        req.setAttribute("isFavorited", isFavorited);

        // Fetch comments for current video
        com.fpoly.demoJava4.dao.CommentDAO commentDAO = new com.fpoly.demoJava4.dao.CommentDAO();
        List<com.fpoly.demoJava4.entities.CommentEntity> comments = commentDAO.getByVideoId(id);
        req.setAttribute("comments", comments);

        // Sidebar recommendations (Chỉ lấy các video cùng thể loại, loại trừ video hiện tại)
        List<VideoEntity> recommendations = new java.util.ArrayList<>();
        if (video.getCategoryEnitity() != null) {
            int catId = video.getCategoryEnitity().getId();
            List<VideoEntity> sameCatVideos = videoDAO.getApprovedListByCategory(catId);
            sameCatVideos.removeIf(v -> v.getId() == id);
            recommendations.addAll(sameCatVideos);
        }

        req.setAttribute("recommendations", recommendations);

        req.getRequestDispatcher("/video-detail.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        doGet(req, resp);
    }
}
