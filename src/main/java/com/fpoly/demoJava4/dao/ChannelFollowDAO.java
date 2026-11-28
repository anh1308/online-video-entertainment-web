package com.fpoly.demoJava4.dao;

import java.util.ArrayList;
import java.util.List;

import com.fpoly.demoJava4.entities.ChannelFollowEntity;
import com.fpoly.demoJava4.entities.UserEntity;
import com.fpoly.demoJava4.utils.JpaUtils;

import jakarta.persistence.EntityManager;
import jakarta.persistence.Query;

/**
 * DAO for managing channel follow relationships.
 */
public class ChannelFollowDAO {

    /** Add a follow relationship */
    public boolean addFollow(ChannelFollowEntity cf) {
        EntityManager em = JpaUtils.getEntityManager();
        try {
            if (!em.getTransaction().isActive()) {
                em.getTransaction().begin();
            }
            em.persist(cf);
            em.getTransaction().commit();
            return true;
        } catch (Exception e) {
            e.printStackTrace();
            if (em.getTransaction().isActive()) {
                em.getTransaction().rollback();
            }
        } finally {
            em.close();
        }
        return false;
    }

    /** Remove a follow relationship */
    public boolean removeFollow(int userId, int channelId) {
        EntityManager em = JpaUtils.getEntityManager();
        try {
            if (!em.getTransaction().isActive()) {
                em.getTransaction().begin();
            }
            String jpql = "SELECT cf FROM ChannelFollowEntity cf WHERE cf.user.id = :uid AND cf.channel.id = :cid";
            Query q = em.createQuery(jpql, ChannelFollowEntity.class);
            q.setParameter("uid", userId);
            q.setParameter("cid", channelId);
            List<ChannelFollowEntity> list = q.getResultList();
            if (!list.isEmpty()) {
                em.remove(em.merge(list.get(0)));
                em.getTransaction().commit();
                return true;
            }
        } catch (Exception e) {
            e.printStackTrace();
            if (em.getTransaction().isActive()) {
                em.getTransaction().rollback();
            }
        } finally {
            em.close();
        }
        return false;
    }

    /** Check if a user follows a channel */
    public boolean isFollowing(int userId, int channelId) {
        EntityManager em = JpaUtils.getEntityManager();
        try {
            String jpql = "SELECT COUNT(cf) FROM ChannelFollowEntity cf WHERE cf.user.id = :uid AND cf.channel.id = :cid";
            Query q = em.createQuery(jpql);
            q.setParameter("uid", userId);
            q.setParameter("cid", channelId);
            Long cnt = (Long) q.getSingleResult();
            return cnt != null && cnt > 0;
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            em.close();
        }
        return false;
    }

    /** Count followers of a channel */
    public int countFollowers(int channelId) {
        EntityManager em = JpaUtils.getEntityManager();
        try {
            String jpql = "SELECT COUNT(cf) FROM ChannelFollowEntity cf WHERE cf.channel.id = :cid";
            Query q = em.createQuery(jpql);
            q.setParameter("cid", channelId);
            Long cnt = (Long) q.getSingleResult();
            return cnt != null ? cnt.intValue() : 0;
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            em.close();
        }
        return 0;
    }

    /** Get list of users following a channel */
    public List<UserEntity> getFollowers(int channelId) {
        EntityManager em = JpaUtils.getEntityManager();
        List<UserEntity> result = new ArrayList<>();
        try {
            String jpql = "SELECT cf.user FROM ChannelFollowEntity cf WHERE cf.channel.id = :cid";
            Query q = em.createQuery(jpql, UserEntity.class);
            q.setParameter("cid", channelId);
            result = q.getResultList();
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            em.close();
        }
        return result;
    }

    // ---------- New helper methods ----------
    /**
     * Follow a channel using userId and channelId.
     * Returns true if the follow relationship was created.
     */
    public boolean follow(int userId, int channelId) {
        EntityManager em = JpaUtils.getEntityManager();
        try {
            UserEntity user = em.find(UserEntity.class, userId);
            UserEntity channel = em.find(UserEntity.class, channelId);
            if (user == null || channel == null) {
                return false;
            }
            ChannelFollowEntity cf = new ChannelFollowEntity();
            cf.setUser(user);
            cf.setChannel(channel);
            return addFollow(cf);
        } finally {
            em.close();
        }
    }

    /**
     * Unfollow a channel (remove follow relationship).
     */
    public boolean unfollow(int userId, int channelId) {
        return removeFollow(userId, channelId);
    }

    /**
     * Get list of channels (UserEntity) that a user is following.
     */
    public List<UserEntity> getFollowedChannels(int userId) {
        EntityManager em = JpaUtils.getEntityManager();
        List<UserEntity> result = new ArrayList<>();
        try {
            String jpql = "SELECT cf.channel FROM ChannelFollowEntity cf WHERE cf.user.id = :uid";
            Query q = em.createQuery(jpql, UserEntity.class);
            q.setParameter("uid", userId);
            result = q.getResultList();
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            em.close();
        }
        return result;
    }
}
