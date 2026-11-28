package com.fpoly.demoJava4.controllers;

import java.io.IOException;

import org.apache.commons.beanutils.BeanUtils;

import com.fpoly.demoJava4.beans.VideoFormBean;
import com.fpoly.demoJava4.config.AuthHelper;
import com.fpoly.demoJava4.dao.CategoryDAO;
import com.fpoly.demoJava4.dao.VideoDAO;
import com.fpoly.demoJava4.entities.UserEntity;
import com.fpoly.demoJava4.entities.VideoEntity;
import com.fpoly.demoJava4.services.VideoServices;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;

@WebServlet({"/channel/video-form", "/channel/video-form/delete", "/channel/video-form/edit"})
@MultipartConfig
public class VideoFormController extends HttpServlet{
	private static final long serialVersionUID = 1L;

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		UserEntity currentUser = AuthHelper.getCurrentUser(req);
		req.setAttribute("currentUser", currentUser);

		String path = req.getServletPath();
		
		// Xử lý xoá video
		if (path.contains("/delete")) {
			String idStr = req.getParameter("id");
			if (idStr != null && !idStr.isEmpty()) {
				int id = Integer.parseInt(idStr);
				VideoDAO videoDAO = new VideoDAO();
				VideoEntity video = videoDAO.getVideoById(id);
				// Đảm bảo chỉ chính chủ hoặc Admin mới có quyền xoá
				if (video != null && (currentUser != null && (video.getUserEntity().getId() == currentUser.getId() || currentUser.getRole() == 3))) {
					videoDAO.delete(id);
				}
			}
			resp.sendRedirect(req.getContextPath() + "/channel/videos");
			return;
		}

		// Xử lý hiển thị form sửa hoặc thêm mới
		CategoryDAO categoryDAO = new CategoryDAO();
		// Chỉ hiển thị thể loại đang hoạt động (không bị khoá)
		req.setAttribute("categories", categoryDAO.getActiveList());

		String idStr = req.getParameter("id");
		if (idStr != null && !idStr.isEmpty()) {
			// Chế độ Edit
			int id = Integer.parseInt(idStr);
			VideoDAO videoDAO = new VideoDAO();
			VideoEntity video = videoDAO.getVideoById(id);
			if (video != null && currentUser != null && (video.getUserEntity().getId() == currentUser.getId() || currentUser.getRole() == 3)) {
				VideoFormBean bean = new VideoFormBean();
				bean.setId(video.getId());
				bean.setTitle(video.getTitle());
				bean.setDesc(video.getDescription());
				bean.setCategory(video.getCategoryEnitity() != null ? video.getCategoryEnitity().getId() : 0);
				bean.setStatus(video.getStatus());
				
				req.setAttribute("bean", bean);
				req.setAttribute("isEdit", true);
			}
		}

		req.getRequestDispatcher("/channel/video-form.jsp").forward(req, resp);
	}
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		UserEntity currentUser = AuthHelper.getCurrentUser(req);
		req.setAttribute("currentUser", currentUser);
		
		try {
			VideoFormBean bean = new VideoFormBean();
			BeanUtils.populate(bean, req.getParameterMap());
			
			Part video = req.getPart("video");
			Part image = req.getPart("image");
			bean.setVideoForm(video);
			bean.setImageForm(image);
			
			if (bean.getErrors().isEmpty()) {
				VideoServices videoServices = new VideoServices();
				boolean success;
				if (bean.getId() > 0) {
					// Cập nhật video đã tồn tại
					success = videoServices.updateVideo(bean, req);
				} else {
					// Thêm video mới
					success = videoServices.createVideo(bean, req);
				}

				if (success) {
					resp.sendRedirect(req.getContextPath() + "/channel/videos");
					return;
				}
				req.setAttribute("error", bean.getId() > 0 ? "Cập nhật video thất bại" : "Thêm video thất bại");
			} 
			req.setAttribute("bean", bean);
			req.setAttribute("isEdit", bean.getId() > 0);
			
		} catch (Exception e) {
			e.printStackTrace();
			req.setAttribute("error", "Đã xảy ra lỗi hệ thống: " + e.getMessage());
		}
		
		CategoryDAO categoryDAO = new CategoryDAO();
		// Chỉ hiển thị thể loại đang hoạt động (không bị khoá)
		req.setAttribute("categories", categoryDAO.getActiveList());
		
		req.getRequestDispatcher("/channel/video-form.jsp").forward(req, resp);
	}
}