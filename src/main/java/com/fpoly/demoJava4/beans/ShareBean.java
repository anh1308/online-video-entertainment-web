package com.fpoly.demoJava4.beans;

import java.util.HashMap;
import java.util.Map;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@AllArgsConstructor
@NoArgsConstructor
@Data
public class ShareBean {
    private int videoId;
    private String emails;
    private String content;

    public Map<String, String> getErrors() {
        Map<String, String> errors = new HashMap<>();

        if (emails == null || emails.trim().isEmpty()) {
            errors.put("errEmails", "Email người nhận không được để trống");
        } else if (!emails.trim().matches("^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\\.[a-zA-Z]{2,}$")) {
            errors.put("errEmails", "Email không đúng định dạng (ví dụ: friend@gmail.com)");
        }

        if (content == null || content.trim().isEmpty()) {
            errors.put("errContent", "Nội dung chia sẻ không được để trống");
        }

        if (videoId <= 0) {
            errors.put("errVideoId", "Video không hợp lệ");
        }

        return errors;
    }
}
