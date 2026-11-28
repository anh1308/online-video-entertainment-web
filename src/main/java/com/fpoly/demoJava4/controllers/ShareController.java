package com.fpoly.demoJava4.controllers;

import com.fpoly.demoJava4.beans.ShareBean;
import com.fpoly.demoJava4.config.AuthHelper;
import com.fpoly.demoJava4.dao.VideoDAO;
import com.fpoly.demoJava4.entities.ShareEntity;
import com.fpoly.demoJava4.entities.UserEntity;
import com.fpoly.demoJava4.entities.VideoEntity;
import com.fpoly.demoJava4.services.ShareService;

import org.apache.commons.beanutils.BeanUtils;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.time.LocalDateTime;

@WebServlet("/share")
public class ShareController extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private final ShareService shareService = new ShareService();
    private final VideoDAO videoDAO = new VideoDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        UserEntity currentUser = AuthHelper.getCurrentUser(req);
        if (currentUser == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        String videoIdStr = req.getParameter("videoId");
        if (videoIdStr == null || videoIdStr.trim().isEmpty()) {
            resp.sendRedirect(req.getContextPath() + "/home");
            return;
        }
        try {
            int videoId = Integer.parseInt(videoIdStr.trim());
            VideoEntity video = videoDAO.getVideoById(videoId);
            if (video == null) {
                resp.sendRedirect(req.getContextPath() + "/home");
                return;
            }
            req.setAttribute("video", video);
            req.getRequestDispatcher("/share.jsp").forward(req, resp);
        } catch (NumberFormatException e) {
            resp.sendRedirect(req.getContextPath() + "/home");
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");

        UserEntity currentUser = AuthHelper.getCurrentUser(req);
        if (currentUser == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        try {
            ShareBean bean = new ShareBean();
            BeanUtils.populate(bean, req.getParameterMap());

            VideoEntity video = videoDAO.getVideoById(bean.getVideoId());
            if (video == null) {
                resp.sendRedirect(req.getContextPath() + "/home");
                return;
            }

            req.setAttribute("bean", bean);
            req.setAttribute("video", video);

            if (bean.getErrors().isEmpty()) {
                ShareEntity share = new ShareEntity();
                share.setUser(currentUser);
                share.setVideo(video);
                String shareText = bean.getEmails().trim() + " | Nội dung: " + bean.getContent().trim();
                share.setEmails(shareText);
                share.setShareDate(LocalDateTime.now());
                shareService.addShare(share);

                resp.sendRedirect(req.getContextPath() + "/video/detail?id=" + bean.getVideoId());
                return;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        req.getRequestDispatcher("/share.jsp").forward(req, resp);
    }
}
