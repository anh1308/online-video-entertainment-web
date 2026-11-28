package com.fpoly.demoJava4.controllers;

import java.io.File;
import java.io.IOException;
import java.nio.file.Paths;

import com.fpoly.demoJava4.config.AuthHelper;
import com.fpoly.demoJava4.dao.UserDAO;
import com.fpoly.demoJava4.entities.UserEntity;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;

@WebServlet("/user/profile")
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024 * 2, // 2MB
    maxFileSize = 1024 * 1024 * 10,      // 10MB
    maxRequestSize = 1024 * 1024 * 50   // 50MB
)
public class ProfileController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		UserEntity currentUser = AuthHelper.getCurrentUser(req);
		if (currentUser == null) {
			resp.sendRedirect(req.getContextPath() + "/login");
			return;
		}
		
		// Refresh user object from DB
		UserDAO userDAO = new UserDAO();
		currentUser = userDAO.getUserById(currentUser.getId());
		req.getSession().setAttribute("currentUser", currentUser);
		req.setAttribute("currentUser", currentUser);

		String action = req.getParameter("action");
		if ("requestChannel".equals(action)) {
			if (currentUser.getRole() == 1 && (currentUser.getChannelRequestStatus() == 0 || currentUser.getChannelRequestStatus() == 3)) {
				currentUser.setChannelRequestStatus(1); // Pending
				userDAO.update(currentUser);
				req.getSession().setAttribute("currentUser", currentUser);
				req.setAttribute("message", "Đã gửi yêu cầu đăng ký Channel thành công!");
			}
			resp.sendRedirect(req.getContextPath() + "/user/profile");
			return;
		}

		req.getRequestDispatcher("/profile.jsp").forward(req, resp);
	}

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		req.setCharacterEncoding("UTF-8");
		resp.setCharacterEncoding("UTF-8");

		UserEntity currentUser = AuthHelper.getCurrentUser(req);
		if (currentUser == null) {
			resp.sendRedirect(req.getContextPath() + "/login");
			return;
		}

		UserDAO userDAO = new UserDAO();
		currentUser = userDAO.getUserById(currentUser.getId());

		String action = req.getParameter("action");
		if ("update".equals(action)) {
			String name = req.getParameter("name");
			String requestChannel = req.getParameter("requestChannel");

			// Cập nhật tên
			if (name != null && !name.trim().isEmpty()) {
				currentUser.setName(name.trim());
			}

			// Cập nhật Avatar bằng file upload từ máy tính
			try {
				Part filePart = req.getPart("avatarFile");
				if (filePart != null && filePart.getSize() > 0 && filePart.getSubmittedFileName() != null && !filePart.getSubmittedFileName().isEmpty()) {
					String fileName = Paths.get(filePart.getSubmittedFileName()).getFileName().toString();
					String uploadPath = getServletContext().getRealPath("/assets/images");
					File uploadDir = new File(uploadPath);
					if (!uploadDir.exists()) uploadDir.mkdirs();

					String savedFileName = "avatar_" + currentUser.getId() + "_" + System.currentTimeMillis() + "_" + fileName;
					filePart.write(uploadPath + File.separator + savedFileName);
					currentUser.setAvatar("/assets/images/" + savedFileName);
				}
			} catch (Exception e) {
				e.printStackTrace();
			}

			// Phân quyền theo vai trò:
			// Nếu là Người dùng thường (role = 1): cho phép yêu cầu làm Creator
			if (currentUser.getRole() == 1) {
				if ("1".equals(requestChannel) || "true".equals(requestChannel)) {
					if (currentUser.getChannelRequestStatus() == 0 || currentUser.getChannelRequestStatus() == 3) {
						currentUser.setChannelRequestStatus(1); // Pending
					}
				}
			}
			// Nếu là Creator (role = 2) hoặc Admin (role = 3): chỉ thay đổi tên và avatar (role không đổi)

			boolean updated = userDAO.update(currentUser);
			if (updated) {
				req.getSession().setAttribute("currentUser", currentUser);
				req.setAttribute("message", "Cập nhật thông tin cá nhân thành công!");
			} else {
				req.setAttribute("error", "Lỗi cập nhật thông tin cá nhân. Vui lòng thử lại.");
			}
		}

		req.setAttribute("currentUser", currentUser);
		req.getRequestDispatcher("/profile.jsp").forward(req, resp);
	}
}
