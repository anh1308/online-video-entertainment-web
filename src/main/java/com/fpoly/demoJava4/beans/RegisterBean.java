package com.fpoly.demoJava4.beans;

import java.util.HashMap;
import java.util.Map;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@AllArgsConstructor
@NoArgsConstructor
@Data
public class RegisterBean {
	private String email;
	private String password;
	private String name;
	
	public Map<String, String> getErrors(){
		Map<String, String> errors = new HashMap<String, String>();
		
		if (this.email == null || this.email.trim().isEmpty()) {
			errors.put("errEmail", "Email không được để trống");
		} else if (!this.email.matches("^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\\.[a-zA-Z]{2,}$")) {
			errors.put("errEmail", "Email không đúng định dạng");
		}
		
		if (this.password == null || this.password.isEmpty()) {
			errors.put("errPassword", "Mật khẩu không được để trống");
		} else if (this.password.length() < 6) {
			errors.put("errPassword", "Mật khẩu có ít nhất 6 ký tự");
		}
		
		if (this.name == null || this.name.trim().isEmpty()) {
			errors.put("errName", "Họ và tên không được để trống");
		}
		
		return errors;
	}
}