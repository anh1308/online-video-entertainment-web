package com.fpoly.demoJava4.services;

import com.fpoly.demoJava4.services.ChannelFollowService;

/**
 * Service layer providing helper methods for user actions such as following channels.
 */
public class UserService {
    private final ChannelFollowService channelFollowService = new ChannelFollowService();

    /**
     * Check if a user follows a specific channel.
     */
    public boolean isFollowing(int userId, int channelId) {
        return channelFollowService.isFollowing(userId, channelId);
    }

    /**
     * Follow a channel.
     */
    public void followChannel(int userId, int channelId) {
        channelFollowService.follow(userId, channelId);
    }

    /**
     * Unfollow a channel.
     */
    public void unfollowChannel(int userId, int channelId) {
        channelFollowService.unfollow(userId, channelId);
    }
}
