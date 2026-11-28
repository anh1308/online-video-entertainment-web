package com.fpoly.demoJava4.config;

import java.io.IOException;

import com.fpoly.demoJava4.entities.UserEntity;

import jakarta.servlet.Filter;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebFilter("/*")
public class AuthFilter implements Filter {

	@Override
	public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
			throws IOException, ServletException {
		HttpServletRequest req = (HttpServletRequest) request;
		HttpServletResponse resp = (HttpServletResponse) response;

		String path = req.getServletPath();

		// Tự động nạp currentUser cho tất cả các trang nếu người dùng đã đăng nhập
		UserEntity currentUser = AuthHelper.getCurrentUser(req);
		if (currentUser != null) {
			req.setAttribute("currentUser", currentUser);
		}

		// Đăng ký các route bảo vệ bắt buộc phải đăng nhập
		boolean isProtected = path.startsWith("/user/") || path.startsWith("/channel/") || path.startsWith("/admin/");

		if (isProtected) {
			if (currentUser == null || !currentUser.isActive()) {
				resp.sendRedirect(req.getContextPath() + "/login");
				return;
			}

			int role = currentUser.getRole();

			if (path.startsWith("/admin/") && role != 3) {
				resp.sendRedirect(req.getContextPath() + "/home");
				return;
			}

			if (path.startsWith("/channel/") && !path.startsWith("/channel/follow") && !path.startsWith("/channel/following") && role != 2 && role != 3) {
				resp.sendRedirect(req.getContextPath() + "/home");
				return;
			}
		}

		chain.doFilter(request, response);
	}
}