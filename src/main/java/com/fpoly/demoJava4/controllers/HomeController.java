package com.fpoly.demoJava4.controllers;

import java.io.IOException;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Set;
import java.util.stream.Collectors;

import com.fpoly.demoJava4.config.AuthHelper;
import com.fpoly.demoJava4.dao.CategoryDAO;
import com.fpoly.demoJava4.dao.VideoDAO;
import com.fpoly.demoJava4.entities.CategoryEntity;
import com.fpoly.demoJava4.entities.UserEntity;
import com.fpoly.demoJava4.entities.VideoEntity;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet({"/home", "/index", ""})
public class HomeController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		// Set current user if logged in
		UserEntity currentUser = AuthHelper.getCurrentUser(req);
		req.setAttribute("currentUser", currentUser);

		// Lấy danh sách thể loại cho thanh tag bar (lọc trùng lặp tên thể loại)
		CategoryDAO categoryDAO = new CategoryDAO();
		List<CategoryEntity> rawCategories = categoryDAO.getActiveList();
		Set<String> seenNames = new HashSet<>();
		List<CategoryEntity> categories = new ArrayList<>();
		for (CategoryEntity cat : rawCategories) {
			if (cat.getName() != null) {
				String nameLower = cat.getName().trim().toLowerCase();
				if (!seenNames.contains(nameLower)) {
					seenNames.add(nameLower);
					categories.add(cat);
				}
			}
		}
		req.setAttribute("categories", categories);

		// Get filter/search parameters
		String catParam = req.getParameter("cat");
		String searchParam = req.getParameter("q");

		Integer selectedCatId = null;
		if (catParam != null && !catParam.trim().isEmpty()) {
			try {
				selectedCatId = Integer.parseInt(catParam.trim());
			} catch (NumberFormatException ignored) {}
		}
		req.setAttribute("selectedCatId", selectedCatId);
		req.setAttribute("searchQuery", searchParam);

		// Get approved videos
		VideoDAO videoDAO = new VideoDAO();
		List<VideoEntity> videos;

		if (selectedCatId != null) {
			CategoryEntity selectedCat = categoryDAO.getCategoryById(selectedCatId);
			if (selectedCat != null && selectedCat.getName() != null) {
				String targetName = selectedCat.getName().trim().toLowerCase();
				videos = videoDAO.getApprovedList().stream()
					.filter(v -> v.getCategoryEnitity() != null 
							  && v.getCategoryEnitity().getName() != null 
							  && v.getCategoryEnitity().getName().trim().toLowerCase().equals(targetName))
					.collect(Collectors.toList());
			} else {
				videos = videoDAO.getApprovedListByCategory(selectedCatId);
			}
		} else {
			videos = videoDAO.getApprovedList();
		}

		// Filter by search query if present
		if (searchParam != null && !searchParam.trim().isEmpty()) {
			String queryLower = searchParam.trim().toLowerCase();
			videos = videos.stream()
				.filter(v ->
					// Tìm theo tiêu đề
					(v.getTitle() != null && v.getTitle().toLowerCase().contains(queryLower)) ||
//					// Tìm theo mô tả
//					(v.getDescription() != null && v.getDescription().toLowerCase().contains(queryLower)) ||
					// Tìm theo tên thể loại (vd: "âm nhạc", "game", "công nghệ")
					(v.getCategoryEnitity() != null && v.getCategoryEnitity().getName() != null &&
					 v.getCategoryEnitity().getName().toLowerCase().contains(queryLower)) ||
					// Tìm theo tên kênh/người đăng
					(v.getUserEntity() != null && v.getUserEntity().getName() != null &&
					 v.getUserEntity().getName().toLowerCase().contains(queryLower))
				)
				.collect(Collectors.toList());
		}

		req.setAttribute("videos", videos);

		req.getRequestDispatcher("/home.jsp").forward(req, resp);
	}

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		doGet(req, resp);
	}
}

