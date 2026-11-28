package com.fpoly.demoJava4.services;

import java.io.File;
import java.util.Date;

import com.fpoly.demoJava4.beans.VideoFormBean;
import com.fpoly.demoJava4.dao.CategoryDAO;
import com.fpoly.demoJava4.dao.UserDAO;
import com.fpoly.demoJava4.dao.VideoDAO;
import com.fpoly.demoJava4.entities.CategoryEntity;
import com.fpoly.demoJava4.entities.UserEntity;
import com.fpoly.demoJava4.entities.VideoEntity;
import com.fpoly.demoJava4.utils.Utils;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.Part;

public class VideoServices {

    /**
     * Đảm bảo thư mục tồn tại trên server. Nếu chưa có thì tự tạo.
     */
    private void ensureDirectoryExists(String absoluteDirPath) {
        File dir = new File(absoluteDirPath);
        if (!dir.exists()) {
            dir.mkdirs();
        }
    }

    private void saveUploadedFile(Part part, String relativePath, HttpServletRequest request) throws Exception {
        String targetPath = request.getServletContext().getRealPath(relativePath);
        if (targetPath != null) {
            File targetFile = new File(targetPath);
            ensureDirectoryExists(targetFile.getParent());

            // 1. Ghi lập tức vào thư mục Runtime của Server (wtpwebapps) để phục vụ ngay cho trình duyệt
            byte[] fileBytes;
            try (java.io.InputStream input = part.getInputStream()) {
                fileBytes = input.readAllBytes();
            }
            java.nio.file.Files.write(targetFile.toPath(), fileBytes, java.nio.file.StandardOpenOption.CREATE, java.nio.file.StandardOpenOption.TRUNCATE_EXISTING);

            // 2. Ghi bất đồng bộ vào thư mục source src/main/webapp trong Eclipse workspace
            // giúp giữ file vĩnh viễn không bị mất khi restart hay rebuild Server, đồng thời không làm ngắt kết nối trình duyệt
            String realPath = request.getServletContext().getRealPath("/");
            if (realPath != null && realPath.contains(".metadata")) {
                int metadataIdx = realPath.indexOf(".metadata");
                String workspaceRoot = realPath.substring(0, metadataIdx);
                String srcWebappPath = workspaceRoot + "ASMJava4" + File.separator + "src" + File.separator + "main" + File.separator + "webapp";
                File srcFolder = new File(srcWebappPath);
                if (srcFolder.exists()) {
                    String srcFilePath = srcWebappPath + relativePath.replace("/", File.separator);
                    File destFile = new File(srcFilePath);
                    ensureDirectoryExists(destFile.getParent());

                    java.util.concurrent.CompletableFuture.runAsync(() -> {
                        try {
                            Thread.sleep(1000);
                            java.nio.file.Files.write(destFile.toPath(), fileBytes, java.nio.file.StandardOpenOption.CREATE, java.nio.file.StandardOpenOption.TRUNCATE_EXISTING);
                        } catch (Exception ignored) {}
                    });
                }
            }
        }
    }

    public boolean createVideo(VideoFormBean bean, HttpServletRequest request) {
        try {
            // ── Lưu file Video ──────────────────────────────────────────────
            String extVideo = bean.getVideoForm().getContentType().split("/")[1];
            String fileNameVideo = String.valueOf(new Date().getTime());
            String pathVideo = "/videos/" + fileNameVideo + "." + extVideo; // Lưu DB
            saveUploadedFile(bean.getVideoForm(), pathVideo, request);

            // ── Lưu file Ảnh thumbnail ───────────────────────────────────────
            String extImage = bean.getImageForm().getContentType().split("/")[1];
            String fileNameImage = String.valueOf(new Date().getTime());
            String pathImage = "/images/" + fileNameImage + "." + extImage; // Lưu DB
            saveUploadedFile(bean.getImageForm(), pathImage, request);

            // ── Tạo VideoEntity và lưu DB ────────────────────────────────────
            VideoEntity videoEntity = new VideoEntity();
            videoEntity.setTitle(bean.getTitle());
            videoEntity.setDescription(bean.getDesc());
            videoEntity.setVideoURL(pathVideo);
            videoEntity.setThumbnailURL(pathImage);
            videoEntity.setPoster(pathImage); // poster = thumbnail mặc định
            videoEntity.setStatus(bean.getStatus());

            // Lấy userId từ cookie => dùng DAO để lấy UserEntity
            String userID = Utils.getCookieByName("userId", request);
            UserDAO userDAO = new UserDAO();
            UserEntity userEntity = userDAO.getUserById(Integer.parseInt(userID));
            videoEntity.setUserEntity(userEntity);

            // Lấy CategoryEntity từ categoryId
            CategoryDAO categoryDAO = new CategoryDAO();
            CategoryEntity categoryEntity = categoryDAO.getCategoryById(bean.getCategory());
            videoEntity.setCategoryEnitity(categoryEntity);

            VideoDAO videoDAO = new VideoDAO();
            return videoDAO.create(videoEntity);

        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean updateVideo(VideoFormBean bean, HttpServletRequest request) {
        try {
            VideoDAO videoDAO = new VideoDAO();
            VideoEntity videoEntity = videoDAO.getVideoById(bean.getId());
            if (videoEntity == null) return false;

            videoEntity.setTitle(bean.getTitle());
            videoEntity.setDescription(bean.getDesc());
            videoEntity.setStatus(bean.getStatus());

            // Cập nhật danh mục
            CategoryDAO categoryDAO = new CategoryDAO();
            CategoryEntity categoryEntity = categoryDAO.getCategoryById(bean.getCategory());
            videoEntity.setCategoryEnitity(categoryEntity);

            // Cập nhật file video nếu có upload mới
            boolean hasVideo = bean.getVideoForm() != null
                    && bean.getVideoForm().getSize() > 0
                    && !bean.getVideoForm().getSubmittedFileName().isEmpty();
            if (hasVideo) {
                String extVideo = bean.getVideoForm().getContentType().split("/")[1];
                String fileNameVideo = String.valueOf(new Date().getTime());
                String pathVideo = "/videos/" + fileNameVideo + "." + extVideo;
                saveUploadedFile(bean.getVideoForm(), pathVideo, request);
                videoEntity.setVideoURL(pathVideo);
            }

            // Cập nhật file ảnh nếu có upload mới
            boolean hasImage = bean.getImageForm() != null
                    && bean.getImageForm().getSize() > 0
                    && !bean.getImageForm().getSubmittedFileName().isEmpty();
            if (hasImage) {
                String extImage = bean.getImageForm().getContentType().split("/")[1];
                String fileNameImage = String.valueOf(new Date().getTime());
                String pathImage = "/images/" + fileNameImage + "." + extImage;

                saveUploadedFile(bean.getImageForm(), pathImage, request);
                videoEntity.setThumbnailURL(pathImage);
            }

            return videoDAO.update(videoEntity);
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }
}
