package com.fpoly.demoJava4.controllers;

import java.io.IOException;
import java.util.List;

import com.fpoly.demoJava4.config.AuthHelper;
import com.fpoly.demoJava4.dao.ChannelFollowDAO;
import com.fpoly.demoJava4.entities.UserEntity;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

/**
 * Hiển thị danh sách các kênh mà user hiện tại đang follow.
 */
@WebServlet("/channel/following")
public class ChannelFollowingController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        UserEntity currentUser = AuthHelper.getCurrentUser(req);
        if (currentUser == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }
        req.setAttribute("currentUser", currentUser);

        ChannelFollowDAO dao = new ChannelFollowDAO();
        List<UserEntity> followedChannels = dao.getFollowedChannels(currentUser.getId());
        req.setAttribute("followedChannels", followedChannels);

        req.getRequestDispatcher("/channel/following.jsp").forward(req, resp);
    }
}
