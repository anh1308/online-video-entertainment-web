package com.fpoly.demoJava4.controllers;

import java.io.IOException;
import java.util.List;

import com.fpoly.demoJava4.config.AuthHelper;
import com.fpoly.demoJava4.dao.VideoDAO;
import com.fpoly.demoJava4.entities.UserEntity;
import com.fpoly.demoJava4.entities.VideoEntity;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/admin/videos")
public class AdminVideoController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		UserEntity currentUser = AuthHelper.getCurrentUser(req);
		req.setAttribute("currentUser", currentUser);

		VideoDAO videoDAO = new VideoDAO();
		String action = req.getParameter("action");
		
		if (action != null && !action.isEmpty()) {
			int id = Integer.parseInt(req.getParameter("id"));
			VideoEntity video = videoDAO.getVideoById(id);
			if (video != null) {
				if ("approve".equals(action)) {
					video.setStatus(3); // Đã duyệt
					videoDAO.update(video);
				} else if ("reject".equals(action)) {
					video.setStatus(4); // Từ chối
					videoDAO.update(video);
				} else if ("unpublish".equals(action)) {
					video.setStatus(1); // Gỡ → trả về trạng thái Chờ duyệt
					videoDAO.update(video);
				}
			}
			resp.sendRedirect(req.getContextPath() + "/admin/videos");
			return;
		}

		List<VideoEntity> videos = videoDAO.getAllVideos();
		req.setAttribute("videos", videos);
		req.getRequestDispatcher("/admin/video-approve.jsp").forward(req, resp);
	}

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		doGet(req, resp);
	}
}
