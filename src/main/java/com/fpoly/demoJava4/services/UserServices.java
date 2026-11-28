package com.fpoly.demoJava4.services;



import com.fpoly.demoJava4.beans.LoginBean;
import com.fpoly.demoJava4.beans.RegisterBean;
import com.fpoly.demoJava4.dao.UserDAO;
import com.fpoly.demoJava4.entities.UserEntity;

import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServletResponse;

public class UserServices {

//	return kiểu gì? boolean || String
//	Trùng email
//	Insert thất bại
//	Insert thành công 
	public String register(RegisterBean bean) {
		try {
//			Kiểm tra email có tồn tại không? 
			
			UserDAO userDAO = new UserDAO();
			boolean checkEmailExist = userDAO.emailExist(bean.getEmail());
			if(checkEmailExist) {
				return "Email đã tồn tại";
			}
			
//			Có thể thực hiện đăng ký tài khoản
//			Convert beans to entity
			UserEntity userEntity = new UserEntity();
			userEntity.setEmail(bean.getEmail());
			userEntity.setPassword(bean.getPassword());
			userEntity.setName(bean.getName());
			userEntity.setRole(1);
			
			boolean insert = userDAO.create(userEntity);
			
			if(!insert) {
				return "Đăng ký thất bại!";
			}
			
			return null;
		} catch (Exception e) {
			e.printStackTrace();
			return "Đăng ký thất bại!";
		}
	}
	
	/**
	 * Đăng nhập - trả về null nếu thành công, trả về thông báo lỗi nếu thất bại
	 */
	public String login(LoginBean bean, HttpServletResponse response) {
//		Kiểm tra có đúng email trong db hay không
//		Nếu đúng => Có đối tượng user entity => Có password 
//		Lấy password trong entity so sánh với password ở bean
		try {
			UserDAO userDAO = new UserDAO();
			UserEntity userEntity = userDAO.getUserByEmail(bean.getEmail());
			if(userEntity == null) return "Đăng nhập thất bại";

//			#1 => Có thể xảy ra lỗi
//			userEntity.getPassword() có thể null.equals()
//			if(!userEntity.getPassword().equals(bean.getPassword())) return false;
//			#2 => Luôn không có lỗi 
//			"".equals(null)
			if(!bean.getPassword().equals(userEntity.getPassword())) return "Đăng nhập thất bại";
			
//			Kiểm tra tài khoản có bị khóa không (status=0 là bị khóa)
			if(userEntity.getStatus() == 0) {
				return "Tài khoản của bạn đã bị khóa";
			}
			
//			Lưu user id và role vào cookies (thời hạn 7 ngày)
			Cookie userIdCookie = new Cookie("userId", String.valueOf(userEntity.getId()));
			userIdCookie.setPath("/");
			userIdCookie.setMaxAge(60 * 60 * 24 * 7);
			
			Cookie userRoleCookie = new Cookie("userRole", String.valueOf(userEntity.getRole()));
			userRoleCookie.setPath("/");
			userRoleCookie.setMaxAge(60 * 60 * 24 * 7);
			
			response.addCookie(userIdCookie);
			response.addCookie(userRoleCookie);
			
			return null; // Đăng nhập thành công
				
		} catch (Exception e) {
			e.printStackTrace();
		}
		
		return "Đăng nhập thất bại";
	}
}