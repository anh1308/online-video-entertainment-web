package com.fpoly.demoJava4.services;

import com.fpoly.demoJava4.dao.ChannelFollowDAO;

/**
 * Service layer wrapping ChannelFollowDAO.
 * Provides methods to check follow status, follow and unfollow a channel.
 */
public class ChannelFollowService {
    private final ChannelFollowDAO followDAO = new ChannelFollowDAO();

    /**
     * Kiểm tra người dùng có theo dõi kênh nào không.
     * @param userId    ID của người dùng
     * @param channelId ID của kênh
     * @return true nếu đã theo dõi, false nếu chưa
     */
    public boolean isFollowing(int userId, int channelId) {
        return followDAO.isFollowing(userId, channelId);
    }

    /** Thêm một bản ghi theo dõi. */
    public void follow(int userId, int channelId) {
        followDAO.follow(userId, channelId);
    }

    /** Xóa bản ghi theo dõi. */
    public void unfollow(int userId, int channelId) {
        followDAO.unfollow(userId, channelId);
    }
}
