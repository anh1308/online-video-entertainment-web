package com.fpoly.demoJava4.dao;

import java.util.ArrayList;
import java.util.List;

import com.fpoly.demoJava4.entities.ShareEntity;
import com.fpoly.demoJava4.utils.JpaUtils;

import jakarta.persistence.EntityManager;
import jakarta.persistence.Query;

/**
 * DAO for managing ShareEntity persistence.
 * Provides basic CRUD operations needed by the assignment.
 */
public class ShareDAO {

    /**
     * Add a new share record.
     */
    public boolean add(ShareEntity share) {
        EntityManager manager = JpaUtils.getEntityManager();
        try {
            if (!manager.getTransaction().isActive()) {
                manager.getTransaction().begin();
            }
            manager.persist(share);
            manager.getTransaction().commit();
            return true;
        } catch (Exception e) {
            e.printStackTrace();
            if (manager.getTransaction().isActive()) {
                manager.getTransaction().rollback();
            }
            return false;
        } finally {
            manager.close();
        }
    }

    /**
     * Retrieve all shares made by a specific user.
     */
    public List<ShareEntity> getSharesByUser(int userId) {
        List<ShareEntity> list = new ArrayList<>();
        EntityManager manager = JpaUtils.getEntityManager();
        try {
            String sql = "SELECT s FROM ShareEntity s WHERE s.user.id = :userId";
            Query query = manager.createQuery(sql, ShareEntity.class);
            query.setParameter("userId", userId);
            list = query.getResultList();
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            manager.close();
        }
        return list;
    }

    /**
     * Retrieve all shares for a specific video.
     */
    public List<ShareEntity> getSharesByVideo(int videoId) {
        List<ShareEntity> list = new ArrayList<>();
        EntityManager manager = JpaUtils.getEntityManager();
        try {
            String sql = "SELECT s FROM ShareEntity s WHERE s.video.id = :videoId";
            Query query = manager.createQuery(sql, ShareEntity.class);
            query.setParameter("videoId", videoId);
            list = query.getResultList();
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            manager.close();
        }
        return list;
    }
}
