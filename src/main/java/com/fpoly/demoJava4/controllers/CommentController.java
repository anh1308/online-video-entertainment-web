package com.fpoly.demoJava4.controllers;

import java.io.IOException;

import com.fpoly.demoJava4.config.AuthHelper;
import com.fpoly.demoJava4.dao.CommentDAO;
import com.fpoly.demoJava4.dao.VideoDAO;
import com.fpoly.demoJava4.entities.CommentEntity;
import com.fpoly.demoJava4.entities.UserEntity;
import com.fpoly.demoJava4.entities.VideoEntity;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/comment")
public class CommentController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		req.setCharacterEncoding("UTF-8");
		resp.setCharacterEncoding("UTF-8");

		UserEntity currentUser = AuthHelper.getCurrentUser(req);
		if (currentUser == null) {
			resp.sendRedirect(req.getContextPath() + "/login");
			return;
		}

		String action = req.getParameter("action");
		String videoIdStr = req.getParameter("videoId");

		if (videoIdStr == null || videoIdStr.trim().isEmpty()) {
			resp.sendRedirect(req.getContextPath() + "/home");
			return;
		}

		int videoId = Integer.parseInt(videoIdStr.trim());
		CommentDAO commentDAO = new CommentDAO();
		VideoDAO videoDAO = new VideoDAO();
		VideoEntity video = videoDAO.getVideoById(videoId);

		if (video == null) {
			resp.sendRedirect(req.getContextPath() + "/home");
			return;
		}

		if ("add".equals(action)) {
			String content = req.getParameter("content");
			if (content != null && !content.trim().isEmpty()) {
				CommentEntity comment = new CommentEntity();
				comment.setUser(currentUser);
				comment.setVideo(video);
				comment.setContent(content.trim());
				comment.setStatus(1); // Active
				commentDAO.create(comment);
			}
		} else if ("edit".equals(action)) {
			String commentIdStr = req.getParameter("commentId");
			String content = req.getParameter("content");
			if (commentIdStr != null && content != null && !content.trim().isEmpty()) {
				int commentId = Integer.parseInt(commentIdStr.trim());
				CommentEntity comment = commentDAO.getById(commentId);
				// Chỉ chính người tạo mới có quyền chỉnh sửa
				if (comment != null && comment.getUser() != null && comment.getUser().getId() == currentUser.getId()) {
					comment.setContent(content.trim());
					commentDAO.update(comment);
				}
			}
		} else if ("delete".equals(action)) {
			String commentIdStr = req.getParameter("commentId");
			if (commentIdStr != null) {
				int commentId = Integer.parseInt(commentIdStr.trim());
				// Chỉ chính người tạo mới có quyền xoá
				commentDAO.delete(commentId, currentUser.getId());
			}
		}

		resp.sendRedirect(req.getContextPath() + "/video/detail?id=" + videoId);
	}

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		doPost(req, resp);
	}
}
