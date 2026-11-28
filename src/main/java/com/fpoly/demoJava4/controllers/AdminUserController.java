package com.fpoly.demoJava4.controllers;

import java.io.IOException;
import java.util.List;

import com.fpoly.demoJava4.config.AuthHelper;
import com.fpoly.demoJava4.dao.UserDAO;
import com.fpoly.demoJava4.entities.UserEntity;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/admin/users")
public class AdminUserController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		UserEntity currentUser = AuthHelper.getCurrentUser(req);
		req.setAttribute("currentUser", currentUser);

		UserDAO userDAO = new UserDAO();
		String action = req.getParameter("action");
		
		if (action != null && !action.isEmpty()) {
			int id = Integer.parseInt(req.getParameter("id"));
			UserEntity user = userDAO.getUserById(id);
			if (user != null) {
				if ("lock".equals(action)) {
					user.setStatus(0); 
					userDAO.update(user);
				} else if ("unlock".equals(action)) {
					user.setStatus(1);
					userDAO.update(user);
				}
			}
			resp.sendRedirect(req.getContextPath() + "/admin/users");
			return;
		}

		List<UserEntity> users = userDAO.getList();
		req.setAttribute("users", users);
		req.getRequestDispatcher("/admin/user-list.jsp").forward(req, resp);
	}

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		doGet(req, resp);
	}
}
