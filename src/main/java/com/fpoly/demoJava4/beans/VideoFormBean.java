package com.fpoly.demoJava4.beans;

import java.util.HashMap;
import java.util.Map;

import jakarta.servlet.http.Part;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@AllArgsConstructor
@NoArgsConstructor
@Data
public class VideoFormBean {
	private int id;
	private String title;
	private String desc;
	private int category;
	private int status;
	
	private Part videoForm;
	private Part imageForm;
	
	public Map<String, String> getErrors() {
		Map<String, String> errors = new HashMap<String, String>();
		
		if (this.title == null || this.title.trim().isEmpty()) {
			errors.put("errTitle", "Tiêu đề không được để trống");
		} else if (this.title.trim().length() < 3) {
			errors.put("errTitle", "Tiêu đề phải có ít nhất 3 ký tự");
		}
		
		if (this.desc == null || this.desc.trim().isEmpty()) {
			errors.put("errDesc", "Mô tả không được để trống");
		} else if (this.desc.trim().length() < 10) {
			errors.put("errDesc", "Mô tả phải có ít nhất 10 ký tự");
		}
		
		if (this.category < 1) {
			errors.put("errCategory", "Vui lòng chọn danh mục");
		}
		
		if (this.status != 1 && this.status != 2 && this.status != 3 && this.status != 4) {
			errors.put("errStatus", "Vui lòng chọn trạng thái");
		}
		
		// For new video, file upload is required. For edit, it's optional.
		boolean hasVideo = this.videoForm != null && this.videoForm.getSize() > 0 && !this.videoForm.getSubmittedFileName().isEmpty();
		if (this.id == 0 && !hasVideo) {
			errors.put("errVideo", "Vui lòng chọn file video");
		} else if (hasVideo) {
			String contentType = this.videoForm.getContentType();
			if (contentType == null || !contentType.startsWith("video/")) {
				errors.put("errVideo", "Định dạng file không hợp lệ (phải là video)");
			} else if (this.videoForm.getSize() > 1024L * 1024L * 1024L) {
				errors.put("errVideo", "Dung lượng video không được vượt quá 1GB");
			}
		}
		
		boolean hasImage = this.imageForm != null && this.imageForm.getSize() > 0 && !this.imageForm.getSubmittedFileName().isEmpty();
		if (this.id == 0 && !hasImage) {
			errors.put("errImage", "Vui lòng chọn file ảnh (poster)");
		} else if (hasImage) {
			String contentType = this.imageForm.getContentType();
			if (contentType == null || !contentType.startsWith("image/")) {
				errors.put("errImage", "Định dạng file không hợp lệ (phải là hình ảnh)");
			} else if (this.imageForm.getSize() > 5L * 1024L * 1024L) {
				errors.put("errImage", "Dung lượng ảnh không được vượt quá 5MB");
			}
		}
		
		return errors;
	}
}