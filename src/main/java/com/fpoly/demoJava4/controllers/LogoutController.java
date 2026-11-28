package com.fpoly.demoJava4.controllers;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/logout")
public class LogoutController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		// Xoá session
		if (req.getSession(false) != null) {
			req.getSession().invalidate();
		}

		// Xoá cookie đăng nhập
		Cookie userIdCookie = new Cookie("userId", "");
		userIdCookie.setPath("/");
		userIdCookie.setMaxAge(0);
		
		Cookie userRoleCookie = new Cookie("userRole", "");
		userRoleCookie.setPath("/");
		userRoleCookie.setMaxAge(0);
		
		resp.addCookie(userIdCookie);
		resp.addCookie(userRoleCookie);
		
		resp.sendRedirect(req.getContextPath() + "/login");
	}
}
