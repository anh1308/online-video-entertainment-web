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

@WebServlet("/admin/channel-requests")
public class AdminChannelRequestController extends HttpServlet {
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
				if ("approve".equals(action)) {
					user.setRole(2); 
					user.setChannelRequestStatus(2); 
					userDAO.update(user);
				} else if ("reject".equals(action)) {
					user.setChannelRequestStatus(3); 
					userDAO.update(user);
				}
			}
			resp.sendRedirect(req.getContextPath() + "/admin/channel-requests");
			return;
		}

		List<UserEntity> pendingRequests = userDAO.getPendingChannelRequests();
		req.setAttribute("pendingRequests", pendingRequests);
		req.getRequestDispatcher("/admin/channel-approve.jsp").forward(req, resp);
	}

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		doGet(req, resp);
	}
}
