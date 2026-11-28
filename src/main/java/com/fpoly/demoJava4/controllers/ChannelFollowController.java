package com.fpoly.demoJava4.controllers;

import com.fpoly.demoJava4.config.AuthHelper;
import com.fpoly.demoJava4.entities.UserEntity;
import com.fpoly.demoJava4.services.UserService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/channel/follow")
public class ChannelFollowController extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private final UserService userService = new UserService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        doPost(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        UserEntity currentUser = AuthHelper.getCurrentUser(req);
        if (currentUser == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }
        String channelIdStr = req.getParameter("channelId");
        if (channelIdStr == null || channelIdStr.trim().isEmpty()) {
            resp.sendRedirect(req.getContextPath() + "/home");
            return;
        }
        try {
            int channelId = Integer.parseInt(channelIdStr.trim());
            String action = req.getParameter("action"); // "follow" hoặc "unfollow"
            if ("follow".equals(action)) {
                userService.followChannel(currentUser.getId(), channelId);
            } else if ("unfollow".equals(action)) {
                userService.unfollowChannel(currentUser.getId(), channelId);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        // quay lại trang trước đó (ví dụ chi tiết video) hoặc về trang chủ
        String referer = req.getHeader("referer");
        if (referer != null && !referer.isEmpty()) {
            resp.sendRedirect(referer);
        } else {
            resp.sendRedirect(req.getContextPath() + "/home");
        }
    }
}
