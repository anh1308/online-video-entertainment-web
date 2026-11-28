package com.fpoly.demoJava4.controllers;
import java.io.IOException;

import org.apache.commons.beanutils.BeanUtils;

import com.fpoly.demoJava4.beans.LoginBean;
import com.fpoly.demoJava4.services.UserServices;

import com.fpoly.demoJava4.dao.UserDAO;
import com.fpoly.demoJava4.entities.UserEntity;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/login")
public class LoginController extends HttpServlet{
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		req.getRequestDispatcher("/login.jsp").forward(req, resp);
	}
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		try {
			LoginBean bean = new LoginBean();
			
			BeanUtils.populate(bean, req.getParameterMap());
			
			req.setAttribute("bean", bean);
			
//			Không có lỗi dữ liệu đầu vào
			if(bean.getErrors().isEmpty()) {
				UserServices userServices = new UserServices();
				String loginResult = userServices.login(bean, resp);
				if(loginResult == null) {
					// Đăng nhập thành công
					UserEntity user = new UserDAO().getUserByEmail(bean.getEmail());
					if (user != null) {
						req.getSession().setAttribute("currentUser", user);
					}
					if (user != null && user.getRole() == 3) {
						resp.sendRedirect(req.getContextPath() + "/admin/videos");
					} else if (user != null && user.getRole() == 2) {
						resp.sendRedirect(req.getContextPath() + "/channel/videos");
					} else {
						resp.sendRedirect(req.getContextPath() + "/home");
					}
					return;
				}
				
				req.setAttribute("errLogin", loginResult);
			}
			
		}catch (Exception e) {
			e.printStackTrace();
		}
		
		req.getRequestDispatcher("/login.jsp").forward(req, resp);
	}
}