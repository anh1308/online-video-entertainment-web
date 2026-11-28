package com.fpoly.demoJava4.dao;

import java.util.ArrayList;
import java.util.List;

import com.fpoly.demoJava4.entities.VideoEntity;
import com.fpoly.demoJava4.utils.JpaUtils;

import jakarta.persistence.EntityManager;
import jakarta.persistence.Query;

public class VideoDAO {

	public List<VideoEntity> getList() {
		List<VideoEntity> videoEntity = new ArrayList<>();
		EntityManager manager = JpaUtils.getEntityManager();
		try {
			String sql = "SELECT * FROM video";
			Query query = manager.createNativeQuery(sql, VideoEntity.class);
			videoEntity = query.getResultList();
		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			manager.close();
		}
		return videoEntity;
	}

	public List<VideoEntity> getList(int channelId) {
		List<VideoEntity> videoEntity = new ArrayList<>();
		EntityManager manager = JpaUtils.getEntityManager();
		try {
			String sql = "SELECT * FROM video WHERE channel_id = ?";
			Query query = manager.createNativeQuery(sql, VideoEntity.class);
			query.setParameter(1, channelId);
			videoEntity = query.getResultList();
		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			manager.close();
		}
		return videoEntity;
	}

	public List<VideoEntity> getApprovedList() {
		List<VideoEntity> videoEntity = new ArrayList<>();
		EntityManager manager = JpaUtils.getEntityManager();
		try {
			String sql = "SELECT * FROM video WHERE approval_status = 3";
			Query query = manager.createNativeQuery(sql, VideoEntity.class);
			videoEntity = query.getResultList();
		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			manager.close();
		}
		return videoEntity;
	}

	public List<VideoEntity> getApprovedListByCategory(int categoryId) {
		List<VideoEntity> videoEntity = new ArrayList<>();
		EntityManager manager = JpaUtils.getEntityManager();
		try {
			String sql = "SELECT * FROM video WHERE approval_status = 3 AND category_id = ?";
			Query query = manager.createNativeQuery(sql, VideoEntity.class);
			query.setParameter(1, categoryId);
			videoEntity = query.getResultList();
		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			manager.close();
		}
		return videoEntity;
	}

	public List<VideoEntity> getAllVideos() {
		List<VideoEntity> videoEntity = new ArrayList<>();
		EntityManager manager = JpaUtils.getEntityManager();
		try {
			String sql = "SELECT * FROM video";
			Query query = manager.createNativeQuery(sql, VideoEntity.class);
			videoEntity = query.getResultList();
		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			manager.close();
		}
		return videoEntity;
	}

	public VideoEntity getVideoById(int id) {
		EntityManager manager = JpaUtils.getEntityManager();
		try {
			VideoEntity videoEntity = manager.find(VideoEntity.class, id);
			return videoEntity;
		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			manager.close();
		}
		return null;
	}

	public boolean create(VideoEntity videoEntity) {
		EntityManager manager = JpaUtils.getEntityManager();
		try {
			if (!manager.getTransaction().isActive()) {
				manager.getTransaction().begin();
			}
			manager.persist(videoEntity);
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

	public boolean update(VideoEntity videoEntity) {
		EntityManager manager = JpaUtils.getEntityManager();
		try {
			if (!manager.getTransaction().isActive()) {
				manager.getTransaction().begin();
			}
			manager.merge(videoEntity);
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

	public boolean delete(int id) {
		EntityManager manager = JpaUtils.getEntityManager();
		try {
			if (!manager.getTransaction().isActive()) {
				manager.getTransaction().begin();
			}
			VideoEntity videoEntity = manager.find(VideoEntity.class, id);
			if (videoEntity != null) {
				// Phải xoá các bảng con tham chiếu video_id trước để tránh lỗi foreign key
				manager.createNativeQuery("DELETE FROM comment WHERE video_id = ?").setParameter(1, id).executeUpdate();
				manager.createNativeQuery("DELETE FROM favorite WHERE video_id = ?").setParameter(1, id).executeUpdate();
				manager.createNativeQuery("DELETE FROM share WHERE video_id = ?").setParameter(1, id).executeUpdate();
				
				manager.remove(videoEntity);
				manager.getTransaction().commit();
				return true;
			}
		} catch (Exception e) {
			e.printStackTrace();
			if (manager.getTransaction().isActive()) {
				manager.getTransaction().rollback();
			}
		} finally {
			manager.close();
		}
		return false;
	}
}
