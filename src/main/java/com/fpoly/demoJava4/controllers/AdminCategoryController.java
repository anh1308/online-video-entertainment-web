package com.fpoly.demoJava4.controllers;

import java.io.IOException;
import java.util.List;

import org.apache.commons.beanutils.BeanUtils;

import com.fpoly.demoJava4.beans.CategoryFormBean;
import com.fpoly.demoJava4.config.AuthHelper;
import com.fpoly.demoJava4.dao.CategoryDAO;
import com.fpoly.demoJava4.entities.CategoryEntity;
import com.fpoly.demoJava4.entities.UserEntity;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/admin/categories")
public class AdminCategoryController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		UserEntity currentUser = AuthHelper.getCurrentUser(req);
		req.setAttribute("currentUser", currentUser);

		CategoryDAO categoryDAO = new CategoryDAO();
		String action = req.getParameter("action");
		
		if ("delete".equals(action)) {
			int id = Integer.parseInt(req.getParameter("id"));
			categoryDAO.delete(id);
			resp.sendRedirect(req.getContextPath() + "/admin/categories");
			return;
		}

		if ("edit".equals(action)) {
			int id = Integer.parseInt(req.getParameter("id"));
			CategoryEntity category = categoryDAO.getCategoryById(id);
			if (category != null) {
				CategoryFormBean bean = new CategoryFormBean();
				bean.setId(category.getId());
				bean.setName(category.getName());
				bean.setStatus(category.getStatus());
				req.setAttribute("bean", bean);
				req.setAttribute("isEdit", true);
			}
		}

		List<CategoryEntity> categories = categoryDAO.getList();
		req.setAttribute("categories", categories);
		req.getRequestDispatcher("/admin/categories.jsp").forward(req, resp);
	}

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		UserEntity currentUser = AuthHelper.getCurrentUser(req);
		req.setAttribute("currentUser", currentUser);

		try {
			CategoryFormBean bean = new CategoryFormBean();
			BeanUtils.populate(bean, req.getParameterMap());

			CategoryDAO categoryDAO = new CategoryDAO();

			if (bean.getErrors().isEmpty()) {
				CategoryEntity category = new CategoryEntity();
				category.setName(bean.getName());
				category.setStatus(bean.getStatus());

				boolean success;
				if (bean.getId() > 0) {
					category.setId(bean.getId());
					success = categoryDAO.update(category);
				} else {
					success = categoryDAO.create(category);
				}

				if (success) {
					resp.sendRedirect(req.getContextPath() + "/admin/categories");
					return;
				}
				req.setAttribute("error", "Lưu danh mục thất bại.");
			} else {
				req.setAttribute("bean", bean);
				req.setAttribute("isEdit", bean.getId() > 0);
			}
		} catch (Exception e) {
			e.printStackTrace();
			req.setAttribute("error", "Lỗi: " + e.getMessage());
		}

		CategoryDAO categoryDAO = new CategoryDAO();
		List<CategoryEntity> categories = categoryDAO.getList();
		req.setAttribute("categories", categories);
		req.getRequestDispatcher("/admin/categories.jsp").forward(req, resp);
	}
}
