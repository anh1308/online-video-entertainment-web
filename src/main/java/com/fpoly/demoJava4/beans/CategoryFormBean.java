package com.fpoly.demoJava4.beans;

import java.util.HashMap;
import java.util.Map;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@AllArgsConstructor
@NoArgsConstructor
@Data
public class CategoryFormBean {
	private int id;
	private String name;
	private int status = 1;

	public Map<String, String> getErrors() {
		Map<String, String> errors = new HashMap<>();
		if (this.name == null || this.name.trim().isEmpty()) {
			errors.put("errName", "Tên danh mục không được để trống");
		} else if (this.name.trim().length() < 3) {
			errors.put("errName", "Tên danh mục phải có ít nhất 3 ký tự");
		}
		return errors;
	}
}
