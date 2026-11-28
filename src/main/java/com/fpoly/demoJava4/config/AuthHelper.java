package com.fpoly.demoJava4.config;

import com.fpoly.demoJava4.dao.UserDAO;
import com.fpoly.demoJava4.entities.UserEntity;
import com.fpoly.demoJava4.utils.Utils;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;

public class AuthHelper {
	public static UserEntity getCurrentUser(HttpServletRequest req) {
		if (req == null) return null;

		// 1. Kiểm tra trong Session trước
		HttpSession session = req.getSession(false);
		if (session != null && session.getAttribute("currentUser") != null) {
			UserEntity user = (UserEntity) session.getAttribute("currentUser");
			if (user != null && user.isActive()) {
				return user;
			}
		}

		// 2. Nếu chưa có trong Session, tìm trong Cookie bằng Utils.getCookieByName
		String userIdStr = Utils.getCookieByName("userId", req);
		if (userIdStr != null && !userIdStr.trim().isEmpty()) {
			try {
				int userId = Integer.parseInt(userIdStr.trim());
				UserDAO userDAO = new UserDAO();
				UserEntity user = userDAO.getUserById(userId);
				if (user != null && user.isActive()) {
					req.getSession(true).setAttribute("currentUser", user);
					return user;
				}
			} catch (Exception e) {
				e.printStackTrace();
			}
		}
		return null;
	}
}
