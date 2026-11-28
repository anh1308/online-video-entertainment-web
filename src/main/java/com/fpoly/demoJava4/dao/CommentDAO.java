package com.fpoly.demoJava4.dao;

import java.util.ArrayList;
import java.util.List;

import com.fpoly.demoJava4.entities.CommentEntity;
import com.fpoly.demoJava4.utils.JpaUtils;

import jakarta.persistence.EntityManager;
import jakarta.persistence.Query;

public class CommentDAO {

	@SuppressWarnings("unchecked")
	public List<CommentEntity> getByVideoId(int videoId) {
		List<CommentEntity> comments = new ArrayList<>();
		EntityManager manager = JpaUtils.getEntityManager();
		try {
			String hql = "SELECT c FROM CommentEntity c JOIN FETCH c.user WHERE c.video.id = :videoId AND c.status = 1 ORDER BY c.id DESC";
			Query query = manager.createQuery(hql, CommentEntity.class);
			query.setParameter("videoId", videoId);
			comments = query.getResultList();
		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			manager.close();
		}
		return comments;
	}

	public CommentEntity getById(int id) {
		EntityManager manager = JpaUtils.getEntityManager();
		try {
			return manager.find(CommentEntity.class, id);
		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			manager.close();
		}
		return null;
	}

	public boolean create(CommentEntity comment) {
		EntityManager manager = JpaUtils.getEntityManager();
		try {
			if (!manager.getTransaction().isActive()) {
				manager.getTransaction().begin();
			}
			manager.persist(comment);
			manager.getTransaction().commit();
			return true;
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

	public boolean update(CommentEntity comment) {
		EntityManager manager = JpaUtils.getEntityManager();
		try {
			if (!manager.getTransaction().isActive()) {
				manager.getTransaction().begin();
			}
			manager.merge(comment);
			manager.getTransaction().commit();
			return true;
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

	public boolean delete(int commentId, int userId) {
		EntityManager manager = JpaUtils.getEntityManager();
		try {
			if (!manager.getTransaction().isActive()) {
				manager.getTransaction().begin();
			}
			CommentEntity comment = manager.find(CommentEntity.class, commentId);
			if (comment != null && comment.getUser() != null && comment.getUser().getId() == userId) {
				manager.remove(comment);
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
