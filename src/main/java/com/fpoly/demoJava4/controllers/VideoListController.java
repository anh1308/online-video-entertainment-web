package com.fpoly.demoJava4.controllers;

import java.io.IOException;
import java.util.List;

import com.fpoly.demoJava4.config.AuthHelper;
import com.fpoly.demoJava4.entities.UserEntity;
import com.fpoly.demoJava4.dao.VideoDAO;
import com.fpoly.demoJava4.entities.VideoEntity;
import com.fpoly.demoJava4.utils.Utils;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/channel/videos")
public class VideoListController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		UserEntity currentUser = AuthHelper.getCurrentUser(req);
		req.setAttribute("currentUser", currentUser);
		
		int userId = Integer.parseInt(Utils.getCookieByName("userId", req));
		VideoDAO videoDAO = new VideoDAO();
		List<VideoEntity> videoEntities = videoDAO.getList(userId);
		
		req.setAttribute("videos", videoEntities);
		req.getRequestDispatcher("/channel/video-list.jsp").forward(req, resp);
	}

}
